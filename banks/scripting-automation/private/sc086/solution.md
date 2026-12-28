```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/fiber.sh
#!/usr/bin/env bash
set -euo pipefail
# task: fiber
tar -czf /var/backups/fiber.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/fiber.sh
```
