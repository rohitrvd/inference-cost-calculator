#!/usr/bin/env sh
# Opens the calculator in your default browser. No install, no server needed.
f="$(cd "$(dirname "$0")" && pwd)/index.html"
(command -v xdg-open >/dev/null && xdg-open "$f") || (command -v open >/dev/null && open "$f") || (command -v start >/dev/null && start "" "$f") || echo "Open $f in a browser."
