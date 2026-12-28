```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-file.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/file
EOF
chmod +x /usr/local/bin/restic-file.sh
```
