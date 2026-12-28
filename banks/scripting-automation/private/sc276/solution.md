```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/iron.py
#!/usr/bin/env python3
# task: iron
import sys; print('ok:iron')
EOF
chmod +x /opt/scripts/pycheck/iron.py
```
