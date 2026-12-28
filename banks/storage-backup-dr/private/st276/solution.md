```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-db.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/db
EOF
chmod +x /usr/local/bin/restic-db.sh
```
