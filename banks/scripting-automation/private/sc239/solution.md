```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/oxide.sh
#!/usr/bin/env bash
set -euo pipefail
# task: oxide
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/oxide.sh
```
