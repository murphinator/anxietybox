#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install leiningen if not available
if ! command -v lein &> /dev/null; then
  apt-get install -y -q leiningen
fi

# Download project dependencies
cd "$CLAUDE_PROJECT_DIR/anxietybox"
lein deps 2>&1 || echo "Warning: lein deps failed. Dependencies may need to be downloaded manually."
