```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/harbor.sh
#!/usr/bin/env bash
set -euo pipefail
# task: harbor
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/harbor.sh
```
