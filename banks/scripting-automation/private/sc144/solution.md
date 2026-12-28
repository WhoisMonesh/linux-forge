```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/ember.sh
#!/usr/bin/env bash
set -euo pipefail
# task: ember
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/ember.sh
```
