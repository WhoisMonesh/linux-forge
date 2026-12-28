```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/forge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: forge
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/forge.sh
```
