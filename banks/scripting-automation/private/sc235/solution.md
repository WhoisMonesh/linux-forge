```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/oasis.sh
#!/usr/bin/env bash
set -euo pipefail
# task: oasis
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/oasis.sh
```
