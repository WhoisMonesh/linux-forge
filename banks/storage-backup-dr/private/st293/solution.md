```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-grpc.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/grpc
EOF
chmod +x /usr/local/bin/restic-grpc.sh
```
