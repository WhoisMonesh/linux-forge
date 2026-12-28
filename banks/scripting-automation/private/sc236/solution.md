```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/onyx.sh
#!/usr/bin/env bash
set -euo pipefail
# task: onyx
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/onyx.sh
```
