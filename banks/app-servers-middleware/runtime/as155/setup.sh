#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/geo.py
#!/usr/bin/env python3
"""Production module/DAG: geo.py (gunicorn-wsgi-worker-geo-gun / as155)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as155")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/geo-gunicorn.log"
EOF
