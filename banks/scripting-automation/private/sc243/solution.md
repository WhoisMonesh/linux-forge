```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/gamma.py
#!/usr/bin/env python3
# task: gamma
import sys; print('ok:gamma')
EOF
chmod +x /opt/scripts/pycheck/gamma.py
```
