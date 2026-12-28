```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/matrix.sh
#!/usr/bin/env bash
set -euo pipefail
# task: matrix
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/matrix.sh
```
