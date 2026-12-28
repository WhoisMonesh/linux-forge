```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/lens.py
#!/usr/bin/env python3
# task: lens
import sys; print('ok:lens')
EOF
chmod +x /opt/scripts/pycheck/lens.py
```
