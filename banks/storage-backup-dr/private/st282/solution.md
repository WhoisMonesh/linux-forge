```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-exp.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/exp
EOF
chmod +x /usr/local/bin/restic-exp.sh
```
