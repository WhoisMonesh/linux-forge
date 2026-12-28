#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/fraud.caddy
# Production configuration (fraud.caddy | app-servers-middleware/as113)
fraud.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as113)
EOF
