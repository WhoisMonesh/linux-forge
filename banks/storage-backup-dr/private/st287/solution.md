```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-flow.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/flow
EOF
chmod +x /usr/local/bin/restic-flow.sh
```
