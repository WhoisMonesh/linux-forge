#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/events.caddy
# Production configuration (events.caddy | app-servers-middleware/as105)
events.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as105)
EOF
