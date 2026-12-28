```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/fusion.py
#!/usr/bin/env python3
# task: fusion
import sys; print('ok:fusion')
EOF
chmod +x /opt/scripts/pycheck/fusion.py
```
