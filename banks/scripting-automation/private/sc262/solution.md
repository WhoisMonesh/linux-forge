```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/echo.py
#!/usr/bin/env python3
# task: echo
import sys; print('ok:echo')
EOF
chmod +x /opt/scripts/pycheck/echo.py
```
