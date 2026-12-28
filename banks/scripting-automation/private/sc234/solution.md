```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/nova.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nova
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/nova.sh
```
