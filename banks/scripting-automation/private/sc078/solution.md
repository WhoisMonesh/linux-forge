```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/comet.sh
#!/usr/bin/env bash
set -euo pipefail
# task: comet
tar -czf /var/backups/comet.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/comet.sh
```
