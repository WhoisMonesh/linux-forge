```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/beta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: beta
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/beta.sh
```
