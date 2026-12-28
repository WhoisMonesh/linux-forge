#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/data.caddy
# Production configuration (data.caddy | app-servers-middleware/as100)
data.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as100)
EOF
