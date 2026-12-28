```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/atlas.sh
#!/usr/bin/env bash
set -euo pipefail
# task: atlas
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/atlas.sh
```
