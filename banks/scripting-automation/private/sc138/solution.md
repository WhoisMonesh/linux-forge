```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/comet.sh
#!/usr/bin/env bash
set -euo pipefail
# task: comet
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/comet.sh
```
