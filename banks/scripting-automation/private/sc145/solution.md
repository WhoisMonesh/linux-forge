```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/falcon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: falcon
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/falcon.sh
```
