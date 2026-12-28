#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/erp.caddy
# Production configuration (erp.caddy | app-servers-middleware/as104)
erp.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as104)
EOF
