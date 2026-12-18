#!/usr/bin/env bash
# Runs inside one package (called by `melos run test:shard`).
# Tests only the files that ci/shard_tests.py assigned to this machine.
set -uo pipefail

list="$MELOS_ROOT_PATH/.fan-out/shard/$MELOS_PACKAGE_NAME.txt"
if [ ! -s "$list" ]; then
  echo "$MELOS_PACKAGE_NAME: no test files in this shard"
  exit 0
fi

mkdir -p "$MELOS_ROOT_PATH/test-results"
files=()
while IFS= read -r f; do files+=("$MELOS_ROOT_PATH/$f"); done < "$list"

# --no-pub: `melos bootstrap` already resolved the workspace once. Without it,
# every package resolves the whole workspace again and waits on Flutter's
# startup lock, so packages run one after another instead of in parallel.
flutter test --no-pub \
  --file-reporter "json:$MELOS_ROOT_PATH/test-results/$MELOS_PACKAGE_NAME.json" \
  "${files[@]}"
