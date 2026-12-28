```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cache.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/cache
EOF
chmod +x /usr/local/bin/restic-cache.sh
```
