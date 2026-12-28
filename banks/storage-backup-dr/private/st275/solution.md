```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-data.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/data
EOF
chmod +x /usr/local/bin/restic-data.sh
```
