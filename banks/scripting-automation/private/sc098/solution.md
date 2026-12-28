```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/jet.sh
#!/usr/bin/env bash
set -euo pipefail
# task: jet
tar -czf /var/backups/jet.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/jet.sh
```
