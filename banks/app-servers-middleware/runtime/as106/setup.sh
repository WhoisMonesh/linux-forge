#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/export.caddy
# Production configuration (export.caddy | app-servers-middleware/as106)
export.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as106)
EOF
