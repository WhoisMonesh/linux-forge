```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/beta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: beta
tar -czf /var/backups/beta.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/beta.sh
```
