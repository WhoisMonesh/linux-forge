```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/cedar.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cedar
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/cedar.sh
```
