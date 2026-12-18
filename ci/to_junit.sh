#!/usr/bin/env bash
# Converts the JSON test reports in test-results/ to JUnit XML.
set -euo pipefail
shopt -s nullglob
for report in test-results/*.json; do
  # --base strips the clone path, so suites are named like packages.money.test.money
  dart pub global run junitreport:tojunit --base "$PWD/" \
    --input "$report" --output "${report%.json}.xml"
done
