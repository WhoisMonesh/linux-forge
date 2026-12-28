#!/usr/bin/env bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/config.conf
# Production configuration: config.conf (php-fpm-pool-config-config-p | as257)
# Track: app-servers-middleware | Environment: production
[config]
user = www-data
group = www-data
listen = 127.0.0.1:19999
pm = dynamic
pm.max_children = 25
# End of managed configuration (as257)
EOF
