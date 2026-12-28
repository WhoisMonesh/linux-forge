#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/checkout.caddy
# Production configuration (checkout.caddy | app-servers-middleware/as095)
checkout.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as095)
EOF
