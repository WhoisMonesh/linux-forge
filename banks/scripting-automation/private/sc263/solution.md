```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/edge.py
#!/usr/bin/env python3
# task: edge
import sys; print('ok:edge')
EOF
chmod +x /opt/scripts/pycheck/edge.py
```
