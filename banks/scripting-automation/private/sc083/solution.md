```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/edge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: edge
tar -czf /var/backups/edge.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/edge.sh
```
