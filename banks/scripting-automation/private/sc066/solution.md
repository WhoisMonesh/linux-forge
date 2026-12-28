```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/zeta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: zeta
tar -czf /var/backups/zeta.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/zeta.sh
```
