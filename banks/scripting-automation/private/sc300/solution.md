```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/peak.py
#!/usr/bin/env python3
# task: peak
import sys; print('ok:peak')
EOF
chmod +x /opt/scripts/pycheck/peak.py
```
