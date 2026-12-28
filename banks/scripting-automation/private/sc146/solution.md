```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/fiber.sh
#!/usr/bin/env bash
set -euo pipefail
# task: fiber
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/fiber.sh
```
