```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/mercury.sh
#!/usr/bin/env bash
set -euo pipefail
# task: mercury
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/mercury.sh
```
