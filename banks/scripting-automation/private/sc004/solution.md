```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/delta.sh
#!/usr/bin/env bash
set -euo pipefail
# task: delta
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/delta.sh
```
