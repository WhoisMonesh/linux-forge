```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/lunar.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lunar
tar -czf /var/backups/lunar.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/lunar.sh
```
