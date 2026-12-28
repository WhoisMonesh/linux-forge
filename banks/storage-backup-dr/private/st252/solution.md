```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-api.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/api
EOF
chmod +x /usr/local/bin/restic-api.sh
```
