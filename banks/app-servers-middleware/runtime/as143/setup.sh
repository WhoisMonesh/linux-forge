#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/email.py
#!/usr/bin/env python3
"""Production module/DAG: email.py (gunicorn-wsgi-worker-email-g / as143)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as143")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/email-gunicorn.log"
EOF
