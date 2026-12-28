```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-form.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/form
EOF
chmod +x /usr/local/bin/restic-form.sh
```
