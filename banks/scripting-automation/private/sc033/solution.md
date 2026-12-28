```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/harbor.sh
#!/usr/bin/env bash
set -euo pipefail
# task: harbor
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/harbor.sh
```
