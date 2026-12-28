```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/meadow.sh
#!/usr/bin/env bash
set -euo pipefail
# task: meadow
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/meadow.sh
```
