```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/crown.py
#!/usr/bin/env python3
# task: crown
import sys; print('ok:crown')
EOF
chmod +x /opt/scripts/pycheck/crown.py
```
