```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/core.py
#!/usr/bin/env python3
# task: core
import sys; print('ok:core')
EOF
chmod +x /opt/scripts/pycheck/core.py
```
