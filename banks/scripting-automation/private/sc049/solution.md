```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/mesh.sh
#!/usr/bin/env bash
set -euo pipefail
# task: mesh
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/mesh.sh
```
