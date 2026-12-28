#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/data.py
#!/usr/bin/env python3
"""Production module/DAG: data.py (gunicorn-wsgi-worker-data-gu / as140)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as140")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/data-gunicorn.log"
EOF
