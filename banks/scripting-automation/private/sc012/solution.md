```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/bridge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: bridge
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/bridge.sh
```
