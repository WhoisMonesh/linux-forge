#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/crm.caddy
# Production configuration (crm.caddy | app-servers-middleware/as098)
crm.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as098)
EOF
