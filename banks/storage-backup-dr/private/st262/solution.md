```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-bus.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/bus
EOF
chmod +x /usr/local/bin/restic-bus.sh
```
