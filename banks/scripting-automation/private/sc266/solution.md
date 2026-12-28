```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/fiber.py
#!/usr/bin/env python3
# task: fiber
import sys; print('ok:fiber')
EOF
chmod +x /opt/scripts/pycheck/fiber.py
```
