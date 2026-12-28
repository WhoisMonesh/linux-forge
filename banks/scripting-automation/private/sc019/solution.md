```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/core.sh
#!/usr/bin/env bash
set -euo pipefail
# task: core
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/core.sh
```
