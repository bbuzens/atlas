#!/bin/sh
# Lance toutes les collections Postman du répertoire et produit un rapport JUnit par collection.
set -eu

newman --version
mkdir -p results

find . -name '*.postman_collection.json' | while read -r collection; do
  name=$(basename -- "$collection" .postman_collection.json)
  echo "Collection : $name ($(date))"
  newman run "$collection" --reporters cli,junit \
    --reporter-junit-export "results/${name}_junit_report.xml"
done
