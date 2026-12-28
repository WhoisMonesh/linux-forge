#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/catalog.py
#!/usr/bin/env python3
"""Production module/DAG: catalog.py (gunicorn-wsgi-worker-catalog / as132)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as132")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/catalog-gunicorn.log"
EOF
