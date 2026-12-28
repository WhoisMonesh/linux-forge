```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-ha.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/ha
EOF
chmod +x /usr/local/bin/restic-ha.sh
```
