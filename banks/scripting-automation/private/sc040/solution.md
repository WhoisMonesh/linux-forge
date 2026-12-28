```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/kite.sh
#!/usr/bin/env bash
set -euo pipefail
# task: kite
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/kite.sh
```
