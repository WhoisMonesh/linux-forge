```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/gamma.sh
#!/usr/bin/env bash
set -euo pipefail
# task: gamma
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/gamma.sh
```
