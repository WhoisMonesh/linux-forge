```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/kite.sh
#!/usr/bin/env bash
set -euo pipefail
# task: kite
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/kite.sh
```
