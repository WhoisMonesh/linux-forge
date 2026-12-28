```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/alpha.py
#!/usr/bin/env python3
# task: alpha
import sys; print('ok:alpha')
EOF
chmod +x /opt/scripts/pycheck/alpha.py
```
