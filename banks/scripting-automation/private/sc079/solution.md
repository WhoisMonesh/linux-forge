```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/core.sh
#!/usr/bin/env bash
set -euo pipefail
# task: core
tar -czf /var/backups/core.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/core.sh
```
