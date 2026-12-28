```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/lantern.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lantern
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/lantern.sh
```
