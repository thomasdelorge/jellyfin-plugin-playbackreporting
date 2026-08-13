#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
VERSION="${1:-18.0.0.0}"
mkdir -p artifacts
jprm plugin build "$ROOT" --output artifacts --version "$VERSION" --dotnet-framework net9.0
ls -1 artifacts/*.zip
