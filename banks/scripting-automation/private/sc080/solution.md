```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/crown.sh
#!/usr/bin/env bash
set -euo pipefail
# task: crown
tar -czf /var/backups/crown.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/crown.sh
```
