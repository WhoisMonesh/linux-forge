#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/analytics.py
#!/usr/bin/env python3
"""Production module/DAG: analytics.py (gunicorn-wsgi-worker-analyti / as123)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as123")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/analytics-gunicorn.log"
EOF
