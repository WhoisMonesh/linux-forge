#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/auth.caddy
# Production configuration (auth.caddy | app-servers-middleware/as087)
auth.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as087)
EOF
