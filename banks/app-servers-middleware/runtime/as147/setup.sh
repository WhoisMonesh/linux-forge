#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/feed.py
#!/usr/bin/env python3
"""Production module/DAG: feed.py (gunicorn-wsgi-worker-feed-gu / as147)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as147")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/feed-gunicorn.log"
EOF
