```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cron.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/cron
EOF
chmod +x /usr/local/bin/restic-cron.sh
```
