```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/lattice.sh
#!/usr/bin/env bash
set -euo pipefail
# task: lattice
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/lattice.sh
```
