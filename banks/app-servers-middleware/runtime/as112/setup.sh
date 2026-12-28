#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/forum.caddy
# Production configuration (forum.caddy | app-servers-middleware/as112)
forum.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as112)
EOF
