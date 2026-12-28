```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-gw.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/gw
EOF
chmod +x /usr/local/bin/restic-gw.sh
```
