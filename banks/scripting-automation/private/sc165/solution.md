```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/lunar.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lunar
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/lunar.sh
```
