```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/beacon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: beacon
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/beacon.sh
```
