#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/dashboard.py
#!/usr/bin/env python3
"""Production module/DAG: dashboard.py (gunicorn-wsgi-worker-dashboa / as139)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as139")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/dashboard-gunicorn.log"
EOF
