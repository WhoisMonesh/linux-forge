```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/bridge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: bridge
tar -czf /var/backups/bridge.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/bridge.sh
```
