```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/jade.sh
#!/usr/bin/env bash
set -euo pipefail
# task: jade
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/jade.sh
```
