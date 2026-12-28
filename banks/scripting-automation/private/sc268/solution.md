```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/forge.py
#!/usr/bin/env python3
# task: forge
import sys; print('ok:forge')
EOF
chmod +x /opt/scripts/pycheck/forge.py
```
