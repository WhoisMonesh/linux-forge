```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/matrix.py
#!/usr/bin/env python3
# task: matrix
import sys; print('ok:matrix')
EOF
chmod +x /opt/scripts/pycheck/matrix.py
```
