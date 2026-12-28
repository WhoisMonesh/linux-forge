```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/forge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: forge
tar -czf /var/backups/forge.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/forge.sh
```
