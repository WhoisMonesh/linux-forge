```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/node.sh
#!/usr/bin/env bash
set -euo pipefail
# task: node
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/node.sh
```
