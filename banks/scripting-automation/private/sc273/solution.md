```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/harbor.py
#!/usr/bin/env python3
# task: harbor
import sys; print('ok:harbor')
EOF
chmod +x /opt/scripts/pycheck/harbor.py
```
