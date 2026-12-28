```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/orbit.sh
#!/usr/bin/env bash
set -euo pipefail
# task: orbit
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/orbit.sh
```
