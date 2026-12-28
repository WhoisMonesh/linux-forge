```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/nimbus.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nimbus
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/nimbus.sh
```
