```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/kite.py
#!/usr/bin/env python3
# task: kite
import sys; print('ok:kite')
EOF
chmod +x /opt/scripts/pycheck/kite.py
```
