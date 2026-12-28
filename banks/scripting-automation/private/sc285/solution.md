```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/lunar.py
#!/usr/bin/env python3
# task: lunar
import sys; print('ok:lunar')
EOF
chmod +x /opt/scripts/pycheck/lunar.py
```
