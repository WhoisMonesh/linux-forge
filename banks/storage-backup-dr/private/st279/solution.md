```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-edge.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/edge
EOF
chmod +x /usr/local/bin/restic-edge.sh
```
