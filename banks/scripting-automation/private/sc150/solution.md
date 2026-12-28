```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/fusion.sh
#!/usr/bin/env bash
set -euo pipefail
# task: fusion
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/fusion.sh
```
