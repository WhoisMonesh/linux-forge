```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/jet.py
#!/usr/bin/env python3
# task: jet
import sys; print('ok:jet')
EOF
chmod +x /opt/scripts/pycheck/jet.py
```
