```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/meadow.sh
#!/usr/bin/env bash
set -euo pipefail
# task: meadow
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/meadow.sh
```
