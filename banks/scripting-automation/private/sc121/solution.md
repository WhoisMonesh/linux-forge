```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/alpha.sh
#!/usr/bin/env bash
set -euo pipefail
# task: alpha
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/alpha.sh
```
