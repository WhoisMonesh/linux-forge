```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/cobalt.py
#!/usr/bin/env python3
# task: cobalt
import sys; print('ok:cobalt')
EOF
chmod +x /opt/scripts/pycheck/cobalt.py
```
