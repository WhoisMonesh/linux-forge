```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/echo.sh
#!/usr/bin/env bash
set -euo pipefail
# task: echo
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/echo.sh
```
