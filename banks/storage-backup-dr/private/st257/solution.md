```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-bak.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/bak
EOF
chmod +x /usr/local/bin/restic-bak.sh
```
