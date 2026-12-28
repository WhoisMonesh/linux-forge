#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/billing.caddy
# Production configuration (billing.caddy | app-servers-middleware/as088)
billing.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as088)
EOF
