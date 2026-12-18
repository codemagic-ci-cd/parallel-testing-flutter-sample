#!/usr/bin/env python3
"""Split the workspace's Flutter test files across shards.

  plan    Coordinator only, optional. Splits by the durations in a previous
          JUnit report and writes the full split to a JSON file.
  select  Every machine. Writes this shard's files, one list per package, to
          .fan-out/shard/<package>.txt for ci/test_package.sh.

Without a timing split, files are assigned round-robin in sorted order, so
every machine computes the same split from SHARD_INDEX and SHARD_TOTAL.
"""

import argparse
import glob
import json
import os
import re
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def package_name(package_dir):
    with open(os.path.join(ROOT, package_dir, "pubspec.yaml")) as f:
        return re.search(r"^name:\s*(\S+)", f.read(), re.M).group(1)


def all_test_files():
    files = glob.glob("packages/*/test/**/*_test.dart", root_dir=ROOT, recursive=True)
    return sorted(files)


def split_by_count(files, total):
    return {i: files[i::total] for i in range(total)}


def suite_key(test_file):
    """junitreport names a suite after its file as a dotted path without
    `_test.dart`: packages/money/test/money_test.dart -> packages.money.test.money"""
    return test_file[: -len("_test.dart")].replace("/", ".")


def durations_from_junit(path, files):
    """Sum test case durations per test file."""
    keys = {suite_key(f): f for f in files}
    seconds = {}
    for suite in ET.parse(path).getroot().iter("testsuite"):
        name = suite.get("name", "")
        # Merged reports prefix suite names with their source, as in "[shard-1] ".
        name = name.split("] ", 1)[-1]
        match = next((f for key, f in keys.items() if name == key or name.endswith("." + key)), None)
        if match:
            seconds[match] = seconds.get(match, 0.0) + sum(
                float(c.get("time") or 0) for c in suite.iter("testcase"))
    return seconds


def split_by_time(files, total, seconds):
    """Longest file first, each to the shard with the least work so far."""
    known = [s for s in seconds.values() if s > 0]
    default = sum(known) / len(known) if known else 1.0
    shards = {i: [] for i in range(total)}
    load = [0.0] * total
    for f in sorted(files, key=lambda f: (-seconds.get(f, default), f)):
        target = load.index(min(load))
        shards[target].append(f)
        load[target] += seconds.get(f, default)
    for i in range(total):
        print(f"  shard {i}: {len(shards[i])} files, about {load[i]:.0f}s of tests")
    return shards


def plan(args):
    files = all_test_files()
    if args.timings and os.path.exists(args.timings):
        seconds = durations_from_junit(args.timings, files)
        print(f"Splitting {len(files)} files by duration ({len(seconds)} with known timings)")
        shards = split_by_time(files, args.total, seconds)
    else:
        print(f"No timings found, splitting {len(files)} files by count")
        shards = split_by_count(files, args.total)
    os.makedirs(os.path.dirname(args.output) or ".", exist_ok=True)
    with open(args.output, "w") as f:
        json.dump({str(i): v for i, v in shards.items()}, f, indent=2)


def select(args):
    files = all_test_files()
    if args.split and os.path.exists(args.split):
        with open(args.split) as f:
            mine = json.load(f)[str(args.index)]
        source = args.split
    elif os.environ.get("SHARD_FILES"):
        mine = os.environ["SHARD_FILES"].split()
        source = "SHARD_FILES"
    else:
        mine = split_by_count(files, args.total)[args.index]
        source = "count split"
    print(f"Shard {args.index} of {args.total}: {len(mine)} of {len(files)} test files ({source})")

    out_dir = os.path.join(ROOT, ".fan-out", "shard")
    os.makedirs(out_dir, exist_ok=True)
    by_package = {}
    for f in mine:
        package_dir = os.path.join(*f.split("/")[:2])
        by_package.setdefault(package_name(package_dir), []).append(f)
    for name in {package_name(os.path.join(*f.split("/")[:2])) for f in files}:
        path = os.path.join(out_dir, f"{name}.txt")
        with open(path, "w") as out:
            out.writelines(f"{f}\n" for f in by_package.get(name, []))
        for f in by_package.get(name, []):
            print(f"  {f}")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("plan")
    p.add_argument("--total", type=int, required=True)
    p.add_argument("--timings", help="merged JUnit report from an earlier run")
    p.add_argument("--output", default=".fan-out/split.json")
    p.set_defaults(func=plan)
    s = sub.add_parser("select")
    s.add_argument("--index", type=int, required=True)
    s.add_argument("--total", type=int, required=True)
    s.add_argument("--split", help="split file written by `plan` (coordinator only)")
    s.set_defaults(func=select)
    args = parser.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
