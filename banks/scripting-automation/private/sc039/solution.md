```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/kernel.sh
#!/usr/bin/env bash
set -euo pipefail
# task: kernel
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/kernel.sh
```
