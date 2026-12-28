```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/matrix.sh
#!/usr/bin/env bash
set -euo pipefail
# task: matrix
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/matrix.sh
```
