```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-fin.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/fin
EOF
chmod +x /usr/local/bin/restic-fin.sh
```
