#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/helpdesk.caddy
# Production configuration (helpdesk.caddy | app-servers-middleware/as118)
helpdesk.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as118)
EOF
