```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/crown.sh
#!/usr/bin/env bash
set -euo pipefail
# task: crown
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/crown.sh
```
