```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/oasis.sh
#!/usr/bin/env bash
set -euo pipefail
# task: oasis
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/oasis.sh
```
