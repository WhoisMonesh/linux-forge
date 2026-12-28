#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/admin.caddy
# Production configuration (admin.caddy | app-servers-middleware/as082)
admin.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as082)
EOF
