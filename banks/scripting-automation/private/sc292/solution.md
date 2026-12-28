```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/nimbus.py
#!/usr/bin/env python3
# task: nimbus
import sys; print('ok:nimbus')
EOF
chmod +x /opt/scripts/pycheck/nimbus.py
```
