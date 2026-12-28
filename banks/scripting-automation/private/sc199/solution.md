```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/core.sh
#!/usr/bin/env bash
set -euo pipefail
# task: core
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/core.sh
```
