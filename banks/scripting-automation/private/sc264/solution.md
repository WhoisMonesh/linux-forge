```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/ember.py
#!/usr/bin/env python3
# task: ember
import sys; print('ok:ember')
EOF
chmod +x /opt/scripts/pycheck/ember.py
```
