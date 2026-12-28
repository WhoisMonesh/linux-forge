```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/ember.sh
#!/usr/bin/env bash
set -euo pipefail
# task: ember
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/ember.sh
```
