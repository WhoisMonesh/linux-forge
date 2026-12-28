```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/meadow.sh
#!/usr/bin/env bash
set -euo pipefail
# task: meadow
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/meadow.sh
```
