```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/helix.sh
#!/usr/bin/env bash
set -euo pipefail
# task: helix
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/helix.sh
```
