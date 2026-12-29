#!/usr/bin/env bash
mkdir -p /etc/haproxy /etc/apache2/sites-available
cat <<'EOF' > /etc/haproxy/haproxy.cfg
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
frontend http_front
    bind *:80
    default_backend app_back
backend app_back
    server web1 127.0.0.1:19999 check
EOF
cat <<'EOF' > /etc/apache2/sites-available/edge-tls.conf
<VirtualHost *:443>
    ServerName edge.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
</VirtualHost>
EOF
