```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/glide.sh
#!/usr/bin/env bash
set -euo pipefail
# task: glide
tar -czf /var/backups/glide.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/glide.sh
```
