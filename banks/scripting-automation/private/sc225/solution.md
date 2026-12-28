```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/lunar.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lunar
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/lunar.sh
```
