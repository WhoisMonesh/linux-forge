#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/blog.caddy
# Production configuration (blog.caddy | app-servers-middleware/as089)
blog.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as089)
EOF
