#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/auth.py
#!/usr/bin/env python3
"""Production module/DAG: auth.py (gunicorn-wsgi-worker-auth-gu / as127)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as127")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/auth-gunicorn.log"
EOF
