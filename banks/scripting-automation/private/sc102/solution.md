```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/lattice.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lattice
tar -czf /var/backups/lattice.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/lattice.sh
```
