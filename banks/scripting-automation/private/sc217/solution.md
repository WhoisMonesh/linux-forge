```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/jade.sh
#!/usr/bin/env bash
set -euo pipefail
# task: jade
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/jade.sh
```
