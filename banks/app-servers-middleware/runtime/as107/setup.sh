#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/feed.caddy
# Production configuration (feed.caddy | app-servers-middleware/as107)
feed.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as107)
EOF
