#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/config.py
#!/usr/bin/env python3
"""Production module/DAG: config.py (gunicorn-wsgi-worker-config- / as137)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as137")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/config-gunicorn.log"
EOF
