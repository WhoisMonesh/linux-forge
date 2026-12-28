#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/booking.caddy
# Production configuration (booking.caddy | app-servers-middleware/as090)
booking.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as090)
EOF
