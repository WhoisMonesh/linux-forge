#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/gateway.py
#!/usr/bin/env python3
"""Production module/DAG: gateway.py (gunicorn-wsgi-worker-gateway / as154)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as154")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/gateway-gunicorn.log"
EOF
