```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/fiber.sh
#!/usr/bin/env bash
set -euo pipefail
# task: fiber
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/fiber.sh
```
