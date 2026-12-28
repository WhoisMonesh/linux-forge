```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/mercury.sh
#!/usr/bin/env bash
set -euo pipefail
# task: mercury
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/mercury.sh
```
