#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/chat.caddy
# Production configuration (chat.caddy | app-servers-middleware/as094)
chat.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as094)
EOF
