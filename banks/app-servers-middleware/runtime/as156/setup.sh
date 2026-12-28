#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/graphql.py
#!/usr/bin/env python3
"""Production module/DAG: graphql.py (gunicorn-wsgi-worker-graphql / as156)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as156")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/graphql-gunicorn.log"
EOF
