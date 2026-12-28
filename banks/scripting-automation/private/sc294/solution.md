```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/nova.py
#!/usr/bin/env python3
# task: nova
import sys; print('ok:nova')
EOF
chmod +x /opt/scripts/pycheck/nova.py
```
