#!/usr/bin/env bash
# Install the locked dependencies. Needs Node 22, npm and Python 3.12+; no credentials.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

npm ci --no-audit --no-fund

if [ ! -d .venv ]; then
  "${PYTHON:-python3}" -m venv .venv
fi
if [ -x .venv/bin/python ]; then py=.venv/bin/python; else py=.venv/Scripts/python.exe; fi
"$py" -m pip install --disable-pip-version-check -q -r requirements-print.txt

echo "Setup complete: node $(node --version), $("$py" --version)"
