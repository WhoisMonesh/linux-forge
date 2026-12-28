```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/legacy.sh
#!/usr/bin/env bash
set -euo pipefail
# task: legacy
tar -czf /var/backups/legacy.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/legacy.sh
```
