#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/cms.caddy
# Production configuration (cms.caddy | app-servers-middleware/as096)
cms.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as096)
EOF
