```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/horizon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: horizon
tar -czf /var/backups/horizon.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/horizon.sh
```
