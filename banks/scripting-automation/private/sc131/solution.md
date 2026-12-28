```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/beacon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: beacon
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/beacon.sh
```
