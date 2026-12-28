```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-key.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/key
EOF
chmod +x /usr/local/bin/restic-key.sh
```
