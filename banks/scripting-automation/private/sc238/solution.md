```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/origin.sh
#!/usr/bin/env bash
set -euo pipefail
# task: origin
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/origin.sh
```
