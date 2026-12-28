```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/frost.py
#!/usr/bin/env python3
# task: frost
import sys; print('ok:frost')
EOF
chmod +x /opt/scripts/pycheck/frost.py
```
