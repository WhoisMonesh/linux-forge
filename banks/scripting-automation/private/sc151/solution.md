```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/glide.sh
#!/usr/bin/env bash
set -euo pipefail
# task: glide
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/glide.sh
```
