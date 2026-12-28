```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/kite.sh
#!/usr/bin/env bash
set -euo pipefail
# task: kite
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/kite.sh
```
