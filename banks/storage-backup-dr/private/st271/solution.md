```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cms.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/cms
EOF
chmod +x /usr/local/bin/restic-cms.sh
```
