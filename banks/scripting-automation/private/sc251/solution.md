```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/beacon.py
#!/usr/bin/env python3
# task: beacon
import sys; print('ok:beacon')
EOF
chmod +x /opt/scripts/pycheck/beacon.py
```
