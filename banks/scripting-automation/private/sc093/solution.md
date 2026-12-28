```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/harbor.sh
#!/usr/bin/env bash
set -euo pipefail
# task: harbor
tar -czf /var/backups/harbor.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/harbor.sh
```
