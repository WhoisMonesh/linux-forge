#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/events.py
#!/usr/bin/env python3
"""Production module/DAG: events.py (gunicorn-wsgi-worker-events- / as145)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as145")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/events-gunicorn.log"
EOF
