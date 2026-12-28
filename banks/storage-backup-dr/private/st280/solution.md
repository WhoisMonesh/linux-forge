```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-etl.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/etl
EOF
chmod +x /usr/local/bin/restic-etl.sh
```
