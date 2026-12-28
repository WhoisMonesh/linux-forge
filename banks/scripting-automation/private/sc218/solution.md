```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/jet.sh
#!/usr/bin/env bash
set -euo pipefail
# task: jet
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/jet.sh
```
