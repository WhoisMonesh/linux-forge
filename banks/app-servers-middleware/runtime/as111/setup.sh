#!/usr/bin/env bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/forms.caddy
# Production configuration (forms.caddy | app-servers-middleware/as111)
forms.internal {
    reverse_proxy 127.0.0.1:19999
    encode gzip
}
# End managed section (as111)
EOF
