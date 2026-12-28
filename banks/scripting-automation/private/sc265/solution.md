```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/falcon.py
#!/usr/bin/env python3
# task: falcon
import sys; print('ok:falcon')
EOF
chmod +x /opt/scripts/pycheck/falcon.py
```
