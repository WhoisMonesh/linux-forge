```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/beta.py
#!/usr/bin/env python3
# task: beta
import sys; print('ok:beta')
EOF
chmod +x /opt/scripts/pycheck/beta.py
```
