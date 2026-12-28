#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/chat.py
#!/usr/bin/env python3
"""Production module/DAG: chat.py (gunicorn-wsgi-worker-chat-gu / as134)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as134")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/chat-gunicorn.log"
EOF
