```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/node.py
#!/usr/bin/env python3
# task: node
import sys; print('ok:node')
EOF
chmod +x /opt/scripts/pycheck/node.py
```
