```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-boot.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/boot
EOF
chmod +x /usr/local/bin/restic-boot.sh
```
