```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/forge.sh
#!/usr/bin/env bash
set -euo pipefail
# task: forge
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/forge.sh
```
