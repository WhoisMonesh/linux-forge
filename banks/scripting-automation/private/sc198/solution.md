```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/comet.sh
#!/usr/bin/env bash
set -euo pipefail
# task: comet
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/comet.sh
```
