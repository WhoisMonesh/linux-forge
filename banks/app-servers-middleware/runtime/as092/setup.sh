#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/catalog.caddy
# Production configuration (catalog.caddy | app-servers-middleware/as092)
catalog.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as092)
EOF
