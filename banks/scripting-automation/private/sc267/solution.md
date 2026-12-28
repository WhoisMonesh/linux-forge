```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/flare.py
#!/usr/bin/env python3
# task: flare
import sys; print('ok:flare')
EOF
chmod +x /opt/scripts/pycheck/flare.py
```
