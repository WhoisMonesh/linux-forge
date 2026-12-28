```bash
mkdir -p /opt/scripts/healthcheck
cat <<'EOF' > /opt/scripts/healthcheck/cipher.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cipher
curl -sf http://localhost/healthz
EOF
chmod +x /opt/scripts/healthcheck/cipher.sh
```
