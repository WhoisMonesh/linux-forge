```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/matrix.sh
#!/usr/bin/env bash
set -euo pipefail
# task: matrix
tar -czf /var/backups/matrix.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/matrix.sh
```
