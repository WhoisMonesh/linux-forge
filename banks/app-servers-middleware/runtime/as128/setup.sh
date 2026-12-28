#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/billing.py
#!/usr/bin/env python3
"""Production module/DAG: billing.py (gunicorn-wsgi-worker-billing / as128)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as128")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/billing-gunicorn.log"
EOF
