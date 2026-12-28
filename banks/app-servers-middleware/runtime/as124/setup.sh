#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/api.py
#!/usr/bin/env python3
"""Production module/DAG: api.py (gunicorn-wsgi-worker-api-gun / as124)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as124")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/api-gunicorn.log"
EOF
