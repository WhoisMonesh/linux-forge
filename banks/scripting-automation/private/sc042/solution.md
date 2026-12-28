```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/lattice.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lattice
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/lattice.sh
```
