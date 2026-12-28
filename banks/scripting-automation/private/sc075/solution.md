```bash
mkdir -p /opt/scripts/backup
cat <<'EOF' > /opt/scripts/backup/cipher.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cipher
tar -czf /var/backups/cipher.tar.gz /etc
EOF
chmod +x /opt/scripts/backup/cipher.sh
```
