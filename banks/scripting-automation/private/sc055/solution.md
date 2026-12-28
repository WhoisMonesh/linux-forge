```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/oasis.sh
#!/usr/bin/env bash
set -euo pipefail
# task: oasis
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/oasis.sh
```
