```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/ember.sh
#!/usr/bin/env bash
set -euo pipefail
# task: ember
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/ember.sh
```
