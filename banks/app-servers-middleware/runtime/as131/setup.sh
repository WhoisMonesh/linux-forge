#!/usr/bin/env bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/cart.py
#!/usr/bin/env python3
"""Production module/DAG: cart.py (gunicorn-wsgi-worker-cart-gu / as131)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("as131")

bind = "127.0.0.1:19999"
workers = 4
timeout = 60
accesslog = "/var/log/cart-gunicorn.log"
EOF
