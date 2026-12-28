```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/epsilon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: epsilon
tar -czf /var/backups/epsilon.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/epsilon.sh
```
