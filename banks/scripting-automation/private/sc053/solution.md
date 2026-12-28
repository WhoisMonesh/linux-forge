```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/node.sh
#!/usr/bin/env bash
set -euo pipefail
# task: node
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/node.sh
```
