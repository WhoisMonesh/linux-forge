```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/atlas.sh
#!/usr/bin/env bash
set -euo pipefail
# task: atlas
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/atlas.sh
```
