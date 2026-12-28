```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/origin.py
#!/usr/bin/env python3
# task: origin
import sys; print('ok:origin')
EOF
chmod +x /opt/scripts/pycheck/origin.py
```
