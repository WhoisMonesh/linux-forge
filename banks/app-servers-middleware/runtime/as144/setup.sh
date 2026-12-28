#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/erp.py
#!/usr/bin/env python3
"""Production module/DAG: erp.py (gunicorn-wsgi-worker-erp-gun / as144)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as144")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/erp-gunicorn.log"
EOF
