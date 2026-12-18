#!/usr/bin/env bash
# Converts the JSON test reports in test-results/ to JUnit XML.
set -euo pipefail
shopt -s nullglob
for report in test-results/*.json; do
  dart pub global run junitreport:tojunit --input "$report" --output "${report%.json}.xml"
done
