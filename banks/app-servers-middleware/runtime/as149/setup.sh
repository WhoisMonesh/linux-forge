#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/finance.py
#!/usr/bin/env python3
"""Production module/DAG: finance.py (gunicorn-wsgi-worker-finance / as149)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as149")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/finance-gunicorn.log"
EOF
