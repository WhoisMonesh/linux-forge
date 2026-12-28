#!/usr/bin/env bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/helpdesk.vcl
# Production configuration (helpdesk.vcl | app-servers-middleware/as318)
backend helpdesk_backend {
    .host = "127.0.0.1";
    .port = "19999";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
# End managed section (as318)
EOF
