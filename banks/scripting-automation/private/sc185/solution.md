```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/epsilon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: epsilon
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/epsilon.sh
```
