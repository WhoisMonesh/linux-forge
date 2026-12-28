```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/carbon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: carbon
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/carbon.sh
```
