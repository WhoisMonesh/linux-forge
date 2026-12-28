```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/theta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: theta
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/theta.sh
```
