```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/legacy.py
#!/usr/bin/env python3
# task: legacy
import sys; print('ok:legacy')
EOF
chmod +x /opt/scripts/pycheck/legacy.py
```
