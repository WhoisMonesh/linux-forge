#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/files.caddy
# Production configuration (files.caddy | app-servers-middleware/as108)
files.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as108)
EOF
