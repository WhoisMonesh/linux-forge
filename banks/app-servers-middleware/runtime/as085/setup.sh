#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/assets.caddy
# Production configuration (assets.caddy | app-servers-middleware/as085)
assets.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as085)
EOF
