```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/drift.sh
#!/usr/bin/env bash
set -euo pipefail
# task: drift
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/drift.sh
```
