#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/downloads.py
#!/usr/bin/env python3
"""Production module/DAG: downloads.py (gunicorn-wsgi-worker-downloa / as142)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as142")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/downloads-gunicorn.log"
EOF
