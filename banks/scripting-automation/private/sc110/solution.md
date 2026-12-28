```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/meteor.sh
#!/usr/bin/env bash
set -euo pipefail
# task: meteor
tar -czf /var/backups/meteor.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/meteor.sh
```
