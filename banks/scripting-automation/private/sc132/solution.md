```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/bridge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: bridge
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/bridge.sh
```
