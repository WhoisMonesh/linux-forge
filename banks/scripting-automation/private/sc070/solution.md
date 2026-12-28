```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/atlas.sh
#!/usr/bin/env bash
set -euo pipefail
# task: atlas
tar -czf /var/backups/atlas.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/atlas.sh
```
