```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/gamma.sh
#!/usr/bin/env bash
set -euo pipefail
# task: gamma
tar -czf /var/backups/gamma.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/gamma.sh
```
