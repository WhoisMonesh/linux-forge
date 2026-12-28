```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/jade.sh
#!/usr/bin/env bash
set -euo pipefail
# task: jade
tar -czf /var/backups/jade.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/jade.sh
```
