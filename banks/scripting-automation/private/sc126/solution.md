```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/zeta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: zeta
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/zeta.sh
```
