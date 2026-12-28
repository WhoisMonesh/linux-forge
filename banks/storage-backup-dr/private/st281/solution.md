```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-evt.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/evt
EOF
chmod +x /usr/local/bin/restic-evt.sh
```
