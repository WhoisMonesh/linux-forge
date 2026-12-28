#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/admin.py
#!/usr/bin/env python3
"""Production module/DAG: admin.py (gunicorn-wsgi-worker-admin-g / as122)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as122")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/admin-gunicorn.log"
EOF
