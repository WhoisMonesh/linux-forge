```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/origin.sh
#!/usr/bin/env bash
set -euo pipefail
# task: origin
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/origin.sh
```
