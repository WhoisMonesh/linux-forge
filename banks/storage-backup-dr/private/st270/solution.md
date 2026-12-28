```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cli.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/cli
EOF
chmod +x /usr/local/bin/restic-cli.sh
```
