#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/geo.caddy
# Production configuration (geo.caddy | app-servers-middleware/as115)
geo.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as115)
EOF
