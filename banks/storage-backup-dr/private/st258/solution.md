```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-batch.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/batch
EOF
chmod +x /usr/local/bin/restic-batch.sh
```
