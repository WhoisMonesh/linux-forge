```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/nexus.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nexus
tar -czf /var/backups/nexus.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/nexus.sh
```
