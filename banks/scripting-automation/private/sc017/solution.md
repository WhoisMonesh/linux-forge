```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/cobalt.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cobalt
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/cobalt.sh
```
