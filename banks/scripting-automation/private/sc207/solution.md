```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/flare.sh
#!/usr/bin/env bash
set -euo pipefail
# task: flare
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/flare.sh
```
