```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/legacy.sh
#!/usr/bin/env bash
set -euo pipefail
# task: legacy
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/legacy.sh
```
