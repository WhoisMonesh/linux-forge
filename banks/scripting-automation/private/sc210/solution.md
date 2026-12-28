```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/fusion.sh
#!/usr/bin/env bash
set -euo pipefail
# task: fusion
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/fusion.sh
```
