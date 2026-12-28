```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/carbon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: carbon
tar -czf /var/backups/carbon.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/carbon.sh
```
