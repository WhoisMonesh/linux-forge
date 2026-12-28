```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-iam.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/iam
EOF
chmod +x /usr/local/bin/restic-iam.sh
```
