```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/apex.sh
#!/usr/bin/env bash
set -euo pipefail
# task: apex
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/apex.sh
```
