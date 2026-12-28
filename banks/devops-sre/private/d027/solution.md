```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/env-guard.sh
#!/usr/bin/env bash
set -euo pipefail
EOF
chmod +x /usr/local/bin/env-guard.sh
```
