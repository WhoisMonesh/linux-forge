```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/mesh.sh
#!/usr/bin/env bash
set -euo pipefail
# task: mesh
tar -czf /var/backups/mesh.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/mesh.sh
```
