```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/orbit.sh
#!/usr/bin/env bash
set -euo pipefail
# task: orbit
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/orbit.sh
```
