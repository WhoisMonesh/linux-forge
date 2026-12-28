```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/cloud.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cloud
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/cloud.sh
```
