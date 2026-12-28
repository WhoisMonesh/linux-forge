```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/gamma.sh
#!/usr/bin/env bash
set -euo pipefail
# task: gamma
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/gamma.sh
```
