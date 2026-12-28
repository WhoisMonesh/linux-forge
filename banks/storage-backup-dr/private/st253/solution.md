```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-app.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/app
EOF
chmod +x /usr/local/bin/restic-app.sh
```
