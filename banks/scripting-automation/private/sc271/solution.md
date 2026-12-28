```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/glide.py
#!/usr/bin/env python3
# task: glide
import sys; print('ok:glide')
EOF
chmod +x /opt/scripts/pycheck/glide.py
```
