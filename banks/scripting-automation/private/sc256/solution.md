```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/cloud.py
#!/usr/bin/env python3
# task: cloud
import sys; print('ok:cloud')
EOF
chmod +x /opt/scripts/pycheck/cloud.py
```
