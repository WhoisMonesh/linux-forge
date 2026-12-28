```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/drift.sh
#!/usr/bin/env bash
set -euo pipefail
# task: drift
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/drift.sh
```
