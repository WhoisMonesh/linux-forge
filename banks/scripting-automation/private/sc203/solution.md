```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/edge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: edge
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/edge.sh
```
