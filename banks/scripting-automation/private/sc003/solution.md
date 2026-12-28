```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/gamma.sh
#!/usr/bin/env bash
set -euo pipefail
# task: gamma
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/gamma.sh
```
