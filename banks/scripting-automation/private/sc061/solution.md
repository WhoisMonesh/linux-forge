```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/alpha.sh
#!/usr/bin/env bash
set -euo pipefail
# task: alpha
tar -czf /var/backups/alpha.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/alpha.sh
```
