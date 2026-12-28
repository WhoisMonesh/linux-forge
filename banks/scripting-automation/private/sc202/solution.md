```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/echo.sh
#!/usr/bin/env bash
set -euo pipefail
# task: echo
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/echo.sh
```
