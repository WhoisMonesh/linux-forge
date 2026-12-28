```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/alpha.sh
#!/usr/bin/env bash
set -euo pipefail
# task: alpha
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/alpha.sh
```
