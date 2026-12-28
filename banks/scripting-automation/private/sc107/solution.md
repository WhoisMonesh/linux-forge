```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/meadow.sh
#!/usr/bin/env bash
set -euo pipefail
# task: meadow
tar -czf /var/backups/meadow.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/meadow.sh
```
