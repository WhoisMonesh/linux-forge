```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/ember.sh
#!/usr/bin/env bash
set -euo pipefail
# task: ember
tar -czf /var/backups/ember.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/ember.sh
```
