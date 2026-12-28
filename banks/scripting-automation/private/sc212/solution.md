```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/granite.sh
#!/usr/bin/env bash
set -euo pipefail
# task: granite
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/granite.sh
```
