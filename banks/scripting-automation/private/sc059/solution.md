```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/oxide.sh
#!/usr/bin/env bash
set -euo pipefail
# task: oxide
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/oxide.sh
```
