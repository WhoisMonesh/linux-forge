```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-adm.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/adm
EOF
chmod +x /usr/local/bin/restic-adm.sh
```
