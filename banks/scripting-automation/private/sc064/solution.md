```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/delta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: delta
tar -czf /var/backups/delta.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/delta.sh
```
