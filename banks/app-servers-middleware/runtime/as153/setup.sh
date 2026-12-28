#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/fraud.py
#!/usr/bin/env python3
"""Production module/DAG: fraud.py (gunicorn-wsgi-worker-fraud-g / as153)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as153")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/fraud-gunicorn.log"
EOF
