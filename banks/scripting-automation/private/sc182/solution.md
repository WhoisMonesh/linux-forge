```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/beta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: beta
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/beta.sh
```
