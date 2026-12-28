```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/omega.sh
#!/usr/bin/env bash
set -euo pipefail
# task: omega
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/omega.sh
```
