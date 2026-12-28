```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/comet.sh
#!/usr/bin/env bash
set -euo pipefail
# task: comet
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/comet.sh
```
