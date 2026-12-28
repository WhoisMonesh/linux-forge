```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/drift.py
#!/usr/bin/env python3
# task: drift
import sys; print('ok:drift')
EOF
chmod +x /opt/scripts/pycheck/drift.py
```
