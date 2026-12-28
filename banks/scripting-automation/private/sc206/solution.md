```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/fiber.sh
#!/usr/bin/env bash
set -euo pipefail
# task: fiber
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/fiber.sh
```
