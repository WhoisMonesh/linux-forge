```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/horizon.py
#!/usr/bin/env python3
# task: horizon
import sys; print('ok:horizon')
EOF
chmod +x /opt/scripts/pycheck/horizon.py
```
