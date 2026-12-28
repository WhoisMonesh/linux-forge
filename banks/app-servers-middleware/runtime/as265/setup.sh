#!/usr/bin/env bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/events.conf
# Production configuration: events.conf (php-fpm-pool-config-events-p | as265)
# Track: app-servers-middleware | Environment: production
[events]
user = www-data
group = www-data
listen = 127.0.0.1:19999
pm = dynamic
pm.max_children = 25
# End of managed configuration (as265)
EOF
