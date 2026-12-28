```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-mesh.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/mesh
EOF
chmod +x /usr/local/bin/restic-mesh.sh
```
