```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/meteor.py
#!/usr/bin/env python3
# task: meteor
import sys; print('ok:meteor')
EOF
chmod +x /opt/scripts/pycheck/meteor.py
```
