```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/nimbus.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nimbus
tar -czf /var/backups/nimbus.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/nimbus.sh
```
