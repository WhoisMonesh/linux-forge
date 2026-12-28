```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/zeta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: zeta
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/zeta.sh
```
