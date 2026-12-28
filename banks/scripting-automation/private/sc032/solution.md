```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/granite.sh
#!/usr/bin/env bash
set -euo pipefail
# task: granite
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/granite.sh
```
