#!/usr/bin/env bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/cms.vcl
# Production configuration (cms.vcl | app-servers-middleware/as296)
backend cms_backend {
    .host = "127.0.0.1";
    .port = "19999";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
# End managed section (as296)
EOF
