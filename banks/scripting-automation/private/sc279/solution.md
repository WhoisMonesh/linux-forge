```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/kernel.py
#!/usr/bin/env python3
# task: kernel
import sys; print('ok:kernel')
EOF
chmod +x /opt/scripts/pycheck/kernel.py
```
