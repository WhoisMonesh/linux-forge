```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/frost.sh
#!/usr/bin/env bash
set -euo pipefail
# task: frost
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/frost.sh
```
