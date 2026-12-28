```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/omega.sh
#!/usr/bin/env bash
set -euo pipefail
# task: omega
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/omega.sh
```
