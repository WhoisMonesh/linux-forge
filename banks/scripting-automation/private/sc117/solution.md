```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/orbit.sh
#!/usr/bin/env bash
set -euo pipefail
# task: orbit
tar -czf /var/backups/orbit.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/orbit.sh
```
