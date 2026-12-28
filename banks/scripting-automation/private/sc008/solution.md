```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/omega.sh
#!/usr/bin/env bash
set -euo pipefail
# task: omega
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/omega.sh
```
