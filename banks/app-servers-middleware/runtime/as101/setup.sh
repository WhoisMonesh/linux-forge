#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/docs.caddy
# Production configuration (docs.caddy | app-servers-middleware/as101)
docs.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as101)
EOF
