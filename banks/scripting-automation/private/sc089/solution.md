```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/frost.sh
#!/usr/bin/env bash
set -euo pipefail
# task: frost
tar -czf /var/backups/frost.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/frost.sh
```
