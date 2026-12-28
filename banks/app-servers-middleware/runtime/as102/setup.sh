#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/downloads.caddy
# Production configuration (downloads.caddy | app-servers-middleware/as102)
downloads.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as102)
EOF
