#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/audit.py
#!/usr/bin/env python3
"""Production module/DAG: audit.py (gunicorn-wsgi-worker-audit-g / as126)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as126")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/audit-gunicorn.log"
EOF
