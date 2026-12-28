```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/oasis.py
#!/usr/bin/env python3
# task: oasis
import sys; print('ok:oasis')
EOF
chmod +x /opt/scripts/pycheck/oasis.py
```
