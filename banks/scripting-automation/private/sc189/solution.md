```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/apex.sh
#!/usr/bin/env bash
set -euo pipefail
# task: apex
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/apex.sh
```
