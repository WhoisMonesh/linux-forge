```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/beacon.sh
#!/usr/bin/env bash
set -euo pipefail
# task: beacon
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/beacon.sh
```
