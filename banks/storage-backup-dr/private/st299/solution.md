```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-idx.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/idx
EOF
chmod +x /usr/local/bin/restic-idx.sh
```
