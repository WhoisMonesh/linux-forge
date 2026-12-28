```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/helix.sh
#!/usr/bin/env bash
set -euo pipefail
# task: helix
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/helix.sh
```
