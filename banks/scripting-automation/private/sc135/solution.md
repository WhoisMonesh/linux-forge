```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/cipher.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cipher
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/cipher.sh
```
