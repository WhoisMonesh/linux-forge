```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/theta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: theta
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/theta.sh
```
