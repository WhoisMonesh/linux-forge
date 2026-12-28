```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/cobalt.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cobalt
tar -czf /var/backups/cobalt.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/cobalt.sh
```
