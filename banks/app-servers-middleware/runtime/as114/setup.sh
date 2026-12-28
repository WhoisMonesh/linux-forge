#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/gateway.caddy
# Production configuration (gateway.caddy | app-servers-middleware/as114)
gateway.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as114)
EOF
