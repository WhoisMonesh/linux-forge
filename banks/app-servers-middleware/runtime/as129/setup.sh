#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/blog.py
#!/usr/bin/env python3
"""Production module/DAG: blog.py (gunicorn-wsgi-worker-blog-gu / as129)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as129")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/blog-gunicorn.log"
EOF
