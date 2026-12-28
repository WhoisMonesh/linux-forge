```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/mesh.sh
#!/usr/bin/env bash
set -euo pipefail
# task: mesh
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/mesh.sh
```
