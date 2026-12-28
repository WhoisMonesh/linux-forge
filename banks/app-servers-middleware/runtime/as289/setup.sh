#!/usr/bin/env bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/blog.vcl
# Production configuration (blog.vcl | app-servers-middleware/as289)
backend blog_backend {
    .host = "127.0.0.1";
    .port = "19999";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
# End managed section (as289)
EOF
