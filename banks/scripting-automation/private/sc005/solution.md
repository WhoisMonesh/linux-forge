```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/epsilon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: epsilon
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/epsilon.sh
```
