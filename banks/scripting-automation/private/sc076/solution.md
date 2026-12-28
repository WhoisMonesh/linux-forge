```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/cloud.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cloud
tar -czf /var/backups/cloud.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/cloud.sh
```
