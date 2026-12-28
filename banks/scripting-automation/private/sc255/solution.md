```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/cipher.py
#!/usr/bin/env python3
# task: cipher
import sys; print('ok:cipher')
EOF
chmod +x /opt/scripts/pycheck/cipher.py
```
