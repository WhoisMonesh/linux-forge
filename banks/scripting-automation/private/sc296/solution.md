```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/onyx.py
#!/usr/bin/env python3
# task: onyx
import sys; print('ok:onyx')
EOF
chmod +x /opt/scripts/pycheck/onyx.py
```
