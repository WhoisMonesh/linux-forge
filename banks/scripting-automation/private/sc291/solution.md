```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/nexus.py
#!/usr/bin/env python3
# task: nexus
import sys; print('ok:nexus')
EOF
chmod +x /opt/scripts/pycheck/nexus.py
```
