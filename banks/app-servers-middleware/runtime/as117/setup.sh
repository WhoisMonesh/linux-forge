#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/grpc.caddy
# Production configuration (grpc.caddy | app-servers-middleware/as117)
grpc.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as117)
EOF
