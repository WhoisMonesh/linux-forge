```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-blob.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/blob
EOF
chmod +x /usr/local/bin/restic-blob.sh
```
