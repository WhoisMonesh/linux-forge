```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cdn.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/cdn
EOF
chmod +x /usr/local/bin/restic-cdn.sh
```
