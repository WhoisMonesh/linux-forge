```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/omega.sh
#!/usr/bin/env bash
set -euo pipefail
# task: omega
tar -czf /var/backups/omega.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/omega.sh
```
