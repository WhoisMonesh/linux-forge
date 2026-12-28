```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/legacy.sh
#!/usr/bin/env bash
set -euo pipefail
# task: legacy
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/legacy.sh
```
