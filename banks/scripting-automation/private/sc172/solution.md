```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/nimbus.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nimbus
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/nimbus.sh
```
