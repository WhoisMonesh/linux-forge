#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/grpc.py
#!/usr/bin/env python3
"""Production module/DAG: grpc.py (gunicorn-wsgi-worker-grpc-gu / as157)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as157")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/grpc-gunicorn.log"
EOF
