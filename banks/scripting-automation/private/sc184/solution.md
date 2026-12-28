```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/delta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: delta
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/delta.sh
```
