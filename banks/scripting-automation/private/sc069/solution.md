```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/apex.sh
#!/usr/bin/env bash
set -euo pipefail
# task: apex
tar -czf /var/backups/apex.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/apex.sh
```
