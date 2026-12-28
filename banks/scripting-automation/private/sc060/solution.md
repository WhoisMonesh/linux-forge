```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/peak.sh
#!/usr/bin/env bash
set -euo pipefail
# task: peak
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/peak.sh
```
