```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/cedar.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cedar
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/cedar.sh
```
