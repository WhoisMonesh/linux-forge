```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/lens.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lens
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/lens.sh
```
