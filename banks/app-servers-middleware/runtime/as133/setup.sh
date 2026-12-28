#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/cdn.py
#!/usr/bin/env python3
"""Production module/DAG: cdn.py (gunicorn-wsgi-worker-cdn-gun / as133)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as133")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/cdn-gunicorn.log"
EOF
