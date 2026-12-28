#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/api.caddy
# Production configuration (api.caddy | app-servers-middleware/as084)
api.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as084)
EOF
