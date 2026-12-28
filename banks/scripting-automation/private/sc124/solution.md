```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/delta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: delta
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/delta.sh
```
