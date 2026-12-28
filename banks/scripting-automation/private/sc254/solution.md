```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/cedar.py
#!/usr/bin/env python3
# task: cedar
import sys; print('ok:cedar')
EOF
chmod +x /opt/scripts/pycheck/cedar.py
```
