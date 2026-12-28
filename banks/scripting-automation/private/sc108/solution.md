```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/mercury.sh
#!/usr/bin/env bash
set -euo pipefail
# task: mercury
tar -czf /var/backups/mercury.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/mercury.sh
```
