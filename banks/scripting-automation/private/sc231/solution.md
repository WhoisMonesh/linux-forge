```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/nexus.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nexus
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/nexus.sh
```
