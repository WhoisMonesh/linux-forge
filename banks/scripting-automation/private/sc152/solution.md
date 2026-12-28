```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/granite.sh
#!/usr/bin/env bash
set -euo pipefail
# task: granite
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/granite.sh
```
