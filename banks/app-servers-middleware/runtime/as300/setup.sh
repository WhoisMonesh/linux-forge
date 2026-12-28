#!/usr/bin/env bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/data.vcl
# Production configuration (data.vcl | app-servers-middleware/as300)
backend data_backend {
    .host = "127.0.0.1";
    .port = "19999";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
# End managed section (as300)
EOF
