```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-ci.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/ci
EOF
chmod +x /usr/local/bin/restic-ci.sh
```
