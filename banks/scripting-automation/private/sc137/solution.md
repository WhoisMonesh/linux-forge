```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/cobalt.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cobalt
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/cobalt.sh
```
