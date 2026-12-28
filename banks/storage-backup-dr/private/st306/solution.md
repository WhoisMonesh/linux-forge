```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-log.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/log
EOF
chmod +x /usr/local/bin/restic-log.sh
```
