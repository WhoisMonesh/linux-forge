```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/cloud.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cloud
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/cloud.sh
```
