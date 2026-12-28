```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/helix.sh
#!/usr/bin/env bash
set -euo pipefail
# task: helix
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/helix.sh
```
