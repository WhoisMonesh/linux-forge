```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/jade.py
#!/usr/bin/env python3
# task: jade
import sys; print('ok:jade')
EOF
chmod +x /opt/scripts/pycheck/jade.py
```
