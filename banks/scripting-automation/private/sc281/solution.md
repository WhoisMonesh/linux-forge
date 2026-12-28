```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/lantern.py
#!/usr/bin/env python3
# task: lantern
import sys; print('ok:lantern')
EOF
chmod +x /opt/scripts/pycheck/lantern.py
```
