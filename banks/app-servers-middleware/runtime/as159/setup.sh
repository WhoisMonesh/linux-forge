#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/hr.py
#!/usr/bin/env python3
"""Production module/DAG: hr.py (gunicorn-wsgi-worker-hr-guni / as159)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as159")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/hr-gunicorn.log"
EOF
