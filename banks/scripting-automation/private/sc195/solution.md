```bash
mkdir -p /opt/scripts/audit
cat <<'EOF' > /opt/scripts/audit/cipher.sh
#!/usr/bin/env bash
set -euo pipefail
# task: cipher
stat /etc/shadow
EOF
chmod +x /opt/scripts/audit/cipher.sh
```
