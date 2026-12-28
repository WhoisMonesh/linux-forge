```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-meta.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/meta
EOF
chmod +x /usr/local/bin/restic-meta.sh
```
