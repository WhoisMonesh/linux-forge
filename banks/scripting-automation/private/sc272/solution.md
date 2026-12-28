```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/granite.py
#!/usr/bin/env python3
# task: granite
import sys; print('ok:granite')
EOF
chmod +x /opt/scripts/pycheck/granite.py
```
