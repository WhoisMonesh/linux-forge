```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/iron.sh
#!/usr/bin/env bash
set -euo pipefail
# task: iron
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/iron.sh
```
