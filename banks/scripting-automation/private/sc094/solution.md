```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/helix.sh
#!/usr/bin/env bash
set -euo pipefail
# task: helix
tar -czf /var/backups/helix.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/helix.sh
```
