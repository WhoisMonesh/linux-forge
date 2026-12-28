```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/cedar.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cedar
tar -czf /var/backups/cedar.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/cedar.sh
```
