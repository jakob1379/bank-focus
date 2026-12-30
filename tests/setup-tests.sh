#!/usr/bin/env bash
# Setup script for Playwright tests
# Ensures extension files are in place

set -euo pipefail

cd "$(dirname "$0")/.."

echo "Setting up extension files for testing..."

cp src/content.js src/popup.js src/popup.html chrome/
cp src/content.js src/popup.js src/popup.html firefox/

echo "Extension files ready for testing"
