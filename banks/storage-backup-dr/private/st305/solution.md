```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-kiosk.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/kiosk
EOF
chmod +x /usr/local/bin/restic-kiosk.sh
```
