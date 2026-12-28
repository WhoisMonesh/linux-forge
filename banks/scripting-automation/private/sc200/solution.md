```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/crown.sh
#!/usr/bin/env bash
set -euo pipefail
# task: crown
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/crown.sh
```
