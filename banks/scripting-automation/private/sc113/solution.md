```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/node.sh
#!/usr/bin/env bash
set -euo pipefail
# task: node
tar -czf /var/backups/node.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/node.sh
```
