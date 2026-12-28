```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/atlas.sh
#!/usr/bin/env bash
set -euo pipefail
# task: atlas
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/atlas.sh
```
