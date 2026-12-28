```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/flare.sh
#!/usr/bin/env bash
set -euo pipefail
# task: flare
tar -czf /var/backups/flare.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/flare.sh
```
