```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-map.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/map
EOF
chmod +x /usr/local/bin/restic-map.sh
```
