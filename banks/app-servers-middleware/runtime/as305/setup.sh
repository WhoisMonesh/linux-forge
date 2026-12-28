#!/usr/bin/env bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/events.vcl
# Production configuration (events.vcl | app-servers-middleware/as305)
backend events_backend {
    .host = "127.0.0.1";
    .port = "19999";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
# End managed section (as305)
EOF
