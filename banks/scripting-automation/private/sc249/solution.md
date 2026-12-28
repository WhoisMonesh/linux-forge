```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/apex.py
#!/usr/bin/env python3
# task: apex
import sys; print('ok:apex')
EOF
chmod +x /opt/scripts/pycheck/apex.py
```
