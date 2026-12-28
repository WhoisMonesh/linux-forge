```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/legacy.sh
#!/usr/bin/env bash
set -euo pipefail
# task: legacy
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/legacy.sh
```
