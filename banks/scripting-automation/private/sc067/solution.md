```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/theta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: theta
tar -czf /var/backups/theta.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/theta.sh
```
