#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/files.py
#!/usr/bin/env python3
"""Production module/DAG: files.py (gunicorn-wsgi-worker-files-g / as148)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as148")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/files-gunicorn.log"
EOF
