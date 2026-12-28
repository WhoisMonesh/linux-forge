```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/peak.sh
#!/usr/bin/env bash
set -euo pipefail
# task: peak
tar -czf /var/backups/peak.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/peak.sh
```
