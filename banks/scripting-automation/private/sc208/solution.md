```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/forge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: forge
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/forge.sh
```
