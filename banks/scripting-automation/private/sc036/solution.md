```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/iron.sh
#!/usr/bin/env bash
set -euo pipefail
# task: iron
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/iron.sh
```
