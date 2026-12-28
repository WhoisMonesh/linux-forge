#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/accounts.caddy
# Production configuration (accounts.caddy | app-servers-middleware/as081)
accounts.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as081)
EOF
