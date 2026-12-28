```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-auto.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/auto
EOF
chmod +x /usr/local/bin/restic-auto.sh
```
