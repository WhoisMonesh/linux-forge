```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/zeta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: zeta
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/zeta.sh
```
