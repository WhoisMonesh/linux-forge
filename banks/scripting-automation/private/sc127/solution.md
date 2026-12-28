```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/theta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: theta
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/theta.sh
```
