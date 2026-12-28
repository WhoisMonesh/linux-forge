```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/orbit.sh
#!/usr/bin/env bash
set -euo pipefail
# task: orbit
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/orbit.sh
```
