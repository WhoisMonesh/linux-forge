```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-auth.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/auth
EOF
chmod +x /usr/local/bin/restic-auth.sh
```
