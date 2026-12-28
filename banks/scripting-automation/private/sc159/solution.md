```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/kernel.sh
#!/usr/bin/env bash
set -euo pipefail
# task: kernel
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/kernel.sh
```
