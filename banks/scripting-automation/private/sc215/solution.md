```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/horizon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: horizon
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/horizon.sh
```
