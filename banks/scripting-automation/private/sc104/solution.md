```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/lens.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lens
tar -czf /var/backups/lens.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/lens.sh
```
