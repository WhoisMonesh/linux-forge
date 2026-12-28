```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/iron.sh
#!/usr/bin/env bash
set -euo pipefail
# task: iron
tar -czf /var/backups/iron.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/iron.sh
```
