#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/assets.py
#!/usr/bin/env python3
"""Production module/DAG: assets.py (gunicorn-wsgi-worker-assets- / as125)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as125")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/assets-gunicorn.log"
EOF
