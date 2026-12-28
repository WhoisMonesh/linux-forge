#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/helpdesk.py
#!/usr/bin/env python3
"""Production module/DAG: helpdesk.py (gunicorn-wsgi-worker-helpdes / as158)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as158")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/helpdesk-gunicorn.log"
EOF
