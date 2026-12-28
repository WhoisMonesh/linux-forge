```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-gql.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/gql
EOF
chmod +x /usr/local/bin/restic-gql.sh
```
