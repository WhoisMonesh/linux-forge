```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-hr.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/hr
EOF
chmod +x /usr/local/bin/restic-hr.sh
```
