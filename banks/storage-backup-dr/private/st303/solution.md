```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/restic-job.sh
#!/usr/bin/env bash
set -euo pipefail
echo restic backup /srv/job
EOF
chmod +x /usr/local/bin/restic-job.sh
```
