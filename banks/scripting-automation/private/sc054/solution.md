```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/nova.sh
#!/usr/bin/env bash
set -euo pipefail
# task: nova
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/nova.sh
```
