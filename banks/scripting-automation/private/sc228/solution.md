```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/mercury.sh
#!/usr/bin/env bash
set -euo pipefail
# task: mercury
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/mercury.sh
```
