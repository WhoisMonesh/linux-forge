#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/identity.caddy
# Production configuration (identity.caddy | app-servers-middleware/as120)
identity.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as120)
EOF
