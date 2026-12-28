```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/edge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: edge
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/edge.sh
```
