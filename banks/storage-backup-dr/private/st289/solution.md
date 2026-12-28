```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-fw.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/fw
EOF
chmod +x /usr/local/bin/restic-fw.sh
```
