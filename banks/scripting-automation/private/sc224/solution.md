```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/lens.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lens
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/lens.sh
```
