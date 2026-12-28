```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/node.sh
#!/usr/bin/env bash
set -euo pipefail
# task: node
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/node.sh
```
