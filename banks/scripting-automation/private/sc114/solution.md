```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/nova.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nova
tar -czf /var/backups/nova.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/nova.sh
```
