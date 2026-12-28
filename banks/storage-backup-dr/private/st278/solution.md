```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-docs.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/docs
EOF
chmod +x /usr/local/bin/restic-docs.sh
```
