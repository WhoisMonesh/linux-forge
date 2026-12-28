```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/orbit.py
#!/usr/bin/env python3
# task: orbit
import sys; print('ok:orbit')
EOF
chmod +x /opt/scripts/pycheck/orbit.py
```
