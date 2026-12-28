#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/config.caddy
# Production configuration (config.caddy | app-servers-middleware/as097)
config.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as097)
EOF
