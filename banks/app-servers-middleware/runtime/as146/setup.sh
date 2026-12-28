#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/export.py
#!/usr/bin/env python3
"""Production module/DAG: export.py (gunicorn-wsgi-worker-export- / as146)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as146")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/export-gunicorn.log"
EOF
