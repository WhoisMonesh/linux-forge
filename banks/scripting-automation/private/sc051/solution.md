```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/nexus.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nexus
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/nexus.sh
```
