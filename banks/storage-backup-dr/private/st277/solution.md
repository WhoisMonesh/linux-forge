```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-dns.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/dns
EOF
chmod +x /usr/local/bin/restic-dns.sh
```
