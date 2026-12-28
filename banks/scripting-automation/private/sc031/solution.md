```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/glide.sh
#!/usr/bin/env bash
set -euo pipefail
# task: glide
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/glide.sh
```
