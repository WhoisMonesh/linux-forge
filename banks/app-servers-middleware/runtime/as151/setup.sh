#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/forms.py
#!/usr/bin/env python3
"""Production module/DAG: forms.py (gunicorn-wsgi-worker-forms-g / as151)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as151")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/forms-gunicorn.log"
EOF
