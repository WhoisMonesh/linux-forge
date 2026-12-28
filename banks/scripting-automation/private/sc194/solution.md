```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/cedar.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cedar
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/cedar.sh
```
