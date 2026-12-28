```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/omega.py
#!/usr/bin/env python3
# task: omega
import sys; print('ok:omega')
EOF
chmod +x /opt/scripts/pycheck/omega.py
```
