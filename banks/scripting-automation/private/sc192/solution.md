```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/bridge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: bridge
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/bridge.sh
```
