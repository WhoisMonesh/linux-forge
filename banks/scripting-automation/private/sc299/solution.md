```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/oxide.py
#!/usr/bin/env python3
# task: oxide
import sys; print('ok:oxide')
EOF
chmod +x /opt/scripts/pycheck/oxide.py
```
