#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/booking.py
#!/usr/bin/env python3
"""Production module/DAG: booking.py (gunicorn-wsgi-worker-booking / as130)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as130")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/booking-gunicorn.log"
EOF
