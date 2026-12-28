```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/glide.sh
#!/usr/bin/env bash
set -euo pipefail
# task: glide
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/glide.sh
```
