```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/lantern.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lantern
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/lantern.sh
```
