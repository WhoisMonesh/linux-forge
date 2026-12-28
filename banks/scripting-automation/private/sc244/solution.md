```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/delta.py
#!/usr/bin/env python3
# task: delta
import sys; print('ok:delta')
EOF
chmod +x /opt/scripts/pycheck/delta.py
```
