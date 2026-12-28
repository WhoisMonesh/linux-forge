#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/graphql.caddy
# Production configuration (graphql.caddy | app-servers-middleware/as116)
graphql.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as116)
EOF
