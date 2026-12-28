```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/helix.py
#!/usr/bin/env python3
# task: helix
import sys; print('ok:helix')
EOF
chmod +x /opt/scripts/pycheck/helix.py
```
