```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/kernel.sh
#!/usr/bin/env bash
set -euo pipefail
# task: kernel
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/kernel.sh
```
