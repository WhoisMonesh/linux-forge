```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/horizon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: horizon
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/horizon.sh
```
