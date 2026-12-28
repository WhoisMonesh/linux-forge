#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/hr.caddy
# Production configuration (hr.caddy | app-servers-middleware/as119)
hr.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as119)
EOF
