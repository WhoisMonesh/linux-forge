```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/mercury.py
#!/usr/bin/env python3
# task: mercury
import sys; print('ok:mercury')
EOF
chmod +x /opt/scripts/pycheck/mercury.py
```
