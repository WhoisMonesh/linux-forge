```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/mesh.py
#!/usr/bin/env python3
# task: mesh
import sys; print('ok:mesh')
EOF
chmod +x /opt/scripts/pycheck/mesh.py
```
