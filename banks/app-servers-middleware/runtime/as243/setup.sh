#!/usr/bin/env bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/analytics.conf
# Production configuration: analytics.conf (php-fpm-pool-config-analytic | as243)
# Track: app-servers-middleware | Environment: production
[analytics]
user = www-data
group = www-data
listen = 127.0.0.1:19999
pm = dynamic
pm.max_children = 25
# End of managed configuration (as243)
EOF
