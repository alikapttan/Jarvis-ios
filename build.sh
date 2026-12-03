#!/usr/bin/env bash
set -euo pipefail
git clone https://github.com/halilozat/jarvis.git upstream
cd upstream
git checkout 657b10a139cdb51dbeed7c13e5ba2a3a3ed73eb4
node ../patch-gemini.mjs
npm run setup
npm run build
