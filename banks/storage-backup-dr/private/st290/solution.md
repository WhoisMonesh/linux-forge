```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-geo.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/geo
EOF
chmod +x /usr/local/bin/restic-geo.sh
```
