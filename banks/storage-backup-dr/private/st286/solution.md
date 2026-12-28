```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-flag.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/flag
EOF
chmod +x /usr/local/bin/restic-flag.sh
```
