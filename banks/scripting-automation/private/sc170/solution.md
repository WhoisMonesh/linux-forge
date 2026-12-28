```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/meteor.sh
#!/usr/bin/env bash
set -euo pipefail
# task: meteor
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/meteor.sh
```
