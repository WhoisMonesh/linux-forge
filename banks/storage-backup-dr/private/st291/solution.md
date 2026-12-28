```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-git.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/git
EOF
chmod +x /usr/local/bin/restic-git.sh
```
