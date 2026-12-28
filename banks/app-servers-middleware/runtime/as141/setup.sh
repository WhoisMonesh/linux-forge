#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/docs.py
#!/usr/bin/env python3
"""Production module/DAG: docs.py (gunicorn-wsgi-worker-docs-gu / as141)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as141")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/docs-gunicorn.log"
EOF
