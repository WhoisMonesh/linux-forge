```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/carbon.py
#!/usr/bin/env python3
# task: carbon
import sys; print('ok:carbon')
EOF
chmod +x /opt/scripts/pycheck/carbon.py
```
