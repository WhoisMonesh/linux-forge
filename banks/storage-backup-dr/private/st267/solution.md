```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-cert.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/cert
EOF
chmod +x /usr/local/bin/restic-cert.sh
```
