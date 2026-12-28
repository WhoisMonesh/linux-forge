#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/dashboard.caddy
# Production configuration (dashboard.caddy | app-servers-middleware/as099)
dashboard.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as099)
EOF
