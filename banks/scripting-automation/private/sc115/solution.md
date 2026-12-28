```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/oasis.sh
#!/usr/bin/env bash
set -euo pipefail
# task: oasis
tar -czf /var/backups/oasis.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/oasis.sh
```
