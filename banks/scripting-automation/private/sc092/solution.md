```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/granite.sh
#!/usr/bin/env bash
set -euo pipefail
# task: granite
tar -czf /var/backups/granite.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/granite.sh
```
