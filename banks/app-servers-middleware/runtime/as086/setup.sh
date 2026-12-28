#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/audit.caddy
# Production configuration (audit.caddy | app-servers-middleware/as086)
audit.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as086)
EOF
