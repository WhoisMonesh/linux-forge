```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/origin.sh
#!/usr/bin/env bash
set -euo pipefail
# task: origin
tar -czf /var/backups/origin.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/origin.sh
```
