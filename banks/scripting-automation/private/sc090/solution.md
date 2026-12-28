```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/fusion.sh
#!/usr/bin/env bash
set -euo pipefail
# task: fusion
tar -czf /var/backups/fusion.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/fusion.sh
```
