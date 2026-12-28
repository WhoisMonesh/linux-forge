```bash
mkdir -p /opt/scripts/logscan
cat <<'EOF' > /opt/scripts/logscan/lattice.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lattice
grep -i error /var/log/syslog
EOF
chmod +x /opt/scripts/logscan/lattice.sh
```
