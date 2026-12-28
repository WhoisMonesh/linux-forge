```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/kernel.sh
#!/usr/bin/env bash
set -euo pipefail
# task: kernel
tar -czf /var/backups/kernel.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/kernel.sh
```
