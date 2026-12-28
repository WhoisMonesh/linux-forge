```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/comet.py
#!/usr/bin/env python3
# task: comet
import sys; print('ok:comet')
EOF
chmod +x /opt/scripts/pycheck/comet.py
```
