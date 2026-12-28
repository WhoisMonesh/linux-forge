```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/epsilon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: epsilon
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/epsilon.sh
```
