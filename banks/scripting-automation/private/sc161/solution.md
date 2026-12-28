```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/lantern.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lantern
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/lantern.sh
```
