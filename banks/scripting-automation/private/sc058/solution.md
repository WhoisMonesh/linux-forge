```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/origin.sh
#!/usr/bin/env bash
set -euo pipefail
# task: origin
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/origin.sh
```
