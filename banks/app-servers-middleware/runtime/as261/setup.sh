#!/usr/bin/env bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/docs.conf
# Production configuration: docs.conf (php-fpm-pool-config-docs-php | as261)
# Track: app-servers-middleware | Environment: production
[docs]
user = www-data
group = www-data
listen = 127.0.0.1:19999
pm = dynamic
pm.max_children = 25
# End of managed configuration (as261)
EOF
