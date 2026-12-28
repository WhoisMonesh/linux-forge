#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/checkout.py
#!/usr/bin/env python3
"""Production module/DAG: checkout.py (gunicorn-wsgi-worker-checkou / as135)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as135")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/checkout-gunicorn.log"
EOF
