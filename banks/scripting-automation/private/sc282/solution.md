```bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/lattice.py
#!/usr/bin/env python3
# task: lattice
import sys; print('ok:lattice')
EOF
chmod +x /opt/scripts/pycheck/lattice.py
```
