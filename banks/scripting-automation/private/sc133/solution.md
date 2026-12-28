```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/carbon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: carbon
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/carbon.sh
```
