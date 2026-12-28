```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/flare.sh
#!/usr/bin/env bash
set -euo pipefail
# task: flare
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/flare.sh
```
