#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/finance.caddy
# Production configuration (finance.caddy | app-servers-middleware/as109)
finance.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as109)
EOF
