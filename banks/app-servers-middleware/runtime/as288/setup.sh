#!/usr/bin/env bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/billing.vcl
# Production configuration (billing.vcl | app-servers-middleware/as288)
backend billing_backend {
    .host = "127.0.0.1";
    .port = "19999";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
# End managed section (as288)
EOF
