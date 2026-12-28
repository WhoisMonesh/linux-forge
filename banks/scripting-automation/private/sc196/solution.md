```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/cloud.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cloud
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/cloud.sh
```
