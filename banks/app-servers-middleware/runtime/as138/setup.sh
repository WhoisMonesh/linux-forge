#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/crm.py
#!/usr/bin/env python3
"""Production module/DAG: crm.py (gunicorn-wsgi-worker-crm-gun / as138)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as138")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/crm-gunicorn.log"
EOF
