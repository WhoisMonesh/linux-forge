```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/epsilon.py
#!/usr/bin/env python3
# task: epsilon
import sys; print('ok:epsilon')
EOF
chmod +x /opt/scripts/pycheck/epsilon.py
```
