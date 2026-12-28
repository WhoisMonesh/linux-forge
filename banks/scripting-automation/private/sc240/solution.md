```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/peak.sh
#!/usr/bin/env bash
set -euo pipefail
# task: peak
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/peak.sh
```
