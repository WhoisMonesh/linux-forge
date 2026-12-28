```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/apex.sh
#!/usr/bin/env bash
set -euo pipefail
# task: apex
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/apex.sh
```
