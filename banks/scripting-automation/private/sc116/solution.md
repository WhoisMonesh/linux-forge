```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/onyx.sh
#!/usr/bin/env bash
set -euo pipefail
# task: onyx
tar -czf /var/backups/onyx.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/onyx.sh
```
