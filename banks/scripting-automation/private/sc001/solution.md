```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/alpha.sh
#!/usr/bin/env bash
set -euo pipefail
# task: alpha
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/alpha.sh
```
