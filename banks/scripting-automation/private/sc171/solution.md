```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/nexus.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nexus
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/nexus.sh
```
