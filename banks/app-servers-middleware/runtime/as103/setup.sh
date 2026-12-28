#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/email.caddy
# Production configuration (email.caddy | app-servers-middleware/as103)
email.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as103)
EOF
