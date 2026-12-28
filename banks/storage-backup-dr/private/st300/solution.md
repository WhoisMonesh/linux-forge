```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-img.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/img
EOF
chmod +x /usr/local/bin/restic-img.sh
```
