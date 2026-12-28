```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/bridge.py
#!/usr/bin/env python3
# task: bridge
import sys; print('ok:bridge')
EOF
chmod +x /opt/scripts/pycheck/bridge.py
```
