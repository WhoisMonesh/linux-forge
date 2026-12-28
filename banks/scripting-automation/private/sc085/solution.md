```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/falcon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: falcon
tar -czf /var/backups/falcon.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/falcon.sh
```
