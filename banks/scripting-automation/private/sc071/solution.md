```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/beacon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: beacon
tar -czf /var/backups/beacon.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/beacon.sh
```
