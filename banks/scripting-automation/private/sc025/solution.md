```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/falcon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: falcon
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/falcon.sh
```
