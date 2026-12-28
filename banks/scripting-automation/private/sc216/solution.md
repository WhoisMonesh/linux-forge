```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/iron.sh
#!/usr/bin/env bash
set -euo pipefail
# task: iron
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/iron.sh
```
