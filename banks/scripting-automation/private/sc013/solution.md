```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/carbon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: carbon
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/carbon.sh
```
