```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-hook.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/hook
EOF
chmod +x /usr/local/bin/restic-hook.sh
```
