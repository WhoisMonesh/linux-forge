```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-arch.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/arch
EOF
chmod +x /usr/local/bin/restic-arch.sh
```
