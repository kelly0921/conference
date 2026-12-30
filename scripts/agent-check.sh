#!/usr/bin/env bash
# Run the CI checks and a local serving test. No credentials, provider calls or deployment.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [ -x .venv/bin/python ]; then py=.venv/bin/python
elif [ -x .venv/Scripts/python.exe ]; then py=.venv/Scripts/python.exe
else echo "Run scripts/agent-setup.sh first." >&2; exit 1; fi

step() { printf '\n== %s\n' "$*"; "$@"; }

step "$py" -m unittest discover -s tests
step npm run typecheck
step npm run test:assistant
step npm run test:accuracy
for file in assets/app.js assets/planning.js assets/representative.js assets/assistant.js design/palette-review.js; do
  step node --check "$file"
done
step node --test tests/runtime.test.cjs tests/planning.test.cjs
step "$py" scripts/build.py --check
step "$py" scripts/validate_print.py
step node scripts/build_site.mjs

printf '\n== Serve dist/ and compare responses\n'
"$py" - <<'PY'
import functools
import http.server
import threading
import urllib.request
from pathlib import Path

root = Path("dist")
handler = functools.partial(http.server.SimpleHTTPRequestHandler, directory=str(root))
server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), handler)
threading.Thread(target=server.serve_forever, daemon=True).start()
opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
try:
    for name in ("index.html", "assets/app.js", "assets/assistant.js", "assets/design.css",
                 "output/pdf/conference-playbook-workbook-v5.pdf"):
        url = f"http://127.0.0.1:{server.server_port}/{name}"
        with opener.open(url, timeout=10) as response:
            if response.status != 200 or response.read() != (root / name).read_bytes():
                raise SystemExit(f"Unexpected response for {name}")
        print(f"200 {name}")
finally:
    server.shutdown()
PY

printf '\nAll checks passed.\n'
