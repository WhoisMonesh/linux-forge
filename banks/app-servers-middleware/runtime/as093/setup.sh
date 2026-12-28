#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/cdn.caddy
# Production configuration (cdn.caddy | app-servers-middleware/as093)
cdn.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as093)
EOF
