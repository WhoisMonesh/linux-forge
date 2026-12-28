#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/flags.caddy
# Production configuration (flags.caddy | app-servers-middleware/as110)
flags.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as110)
EOF
