```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/echo.sh
#!/usr/bin/env bash
set -euo pipefail
# task: echo
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/echo.sh
```
