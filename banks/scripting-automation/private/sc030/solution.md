```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/fusion.sh
#!/usr/bin/env bash
set -euo pipefail
# task: fusion
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/fusion.sh
```
