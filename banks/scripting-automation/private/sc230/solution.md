```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/meteor.sh
#!/usr/bin/env bash
set -euo pipefail
# task: meteor
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/meteor.sh
```
