```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/beta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: beta
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/beta.sh
```
