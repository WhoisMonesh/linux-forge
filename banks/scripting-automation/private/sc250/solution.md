```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/atlas.py
#!/usr/bin/env python3
# task: atlas
import sys; print('ok:atlas')
EOF
chmod +x /opt/scripts/pycheck/atlas.py
```
