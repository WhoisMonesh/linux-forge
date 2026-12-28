#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/identity.py
#!/usr/bin/env python3
"""Production module/DAG: identity.py (gunicorn-wsgi-worker-identit / as160)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as160")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/identity-gunicorn.log"
EOF
