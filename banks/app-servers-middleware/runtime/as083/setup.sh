#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/analytics.caddy
# Production configuration (analytics.caddy | app-servers-middleware/as083)
analytics.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as083)
EOF
