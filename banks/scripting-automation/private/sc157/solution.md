```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/jade.sh
#!/usr/bin/env bash
set -euo pipefail
# task: jade
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/jade.sh
```
