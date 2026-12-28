```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/drift.sh
#!/usr/bin/env bash
set -euo pipefail
# task: drift
tar -czf /var/backups/drift.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/drift.sh
```
