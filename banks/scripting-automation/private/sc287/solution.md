```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/meadow.py
#!/usr/bin/env python3
# task: meadow
import sys; print('ok:meadow')
EOF
chmod +x /opt/scripts/pycheck/meadow.py
```
