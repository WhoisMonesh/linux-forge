```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/horizon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: horizon
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/horizon.sh
```
