```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/cobalt.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cobalt
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/cobalt.sh
```
