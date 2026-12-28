```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/falcon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: falcon
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/falcon.sh
```
