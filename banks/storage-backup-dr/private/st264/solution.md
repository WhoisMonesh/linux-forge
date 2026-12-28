```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-calc.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/calc
EOF
chmod +x /usr/local/bin/restic-calc.sh
```
