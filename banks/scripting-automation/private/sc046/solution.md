```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/matrix.sh
#!/usr/bin/env bash
set -euo pipefail
# task: matrix
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/matrix.sh
```
