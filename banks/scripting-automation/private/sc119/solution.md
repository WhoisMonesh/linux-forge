```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/oxide.sh
#!/usr/bin/env bash
set -euo pipefail
# task: oxide
tar -czf /var/backups/oxide.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/oxide.sh
```
