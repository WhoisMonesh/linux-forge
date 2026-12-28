```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/lantern.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lantern
tar -czf /var/backups/lantern.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/lantern.sh
```
