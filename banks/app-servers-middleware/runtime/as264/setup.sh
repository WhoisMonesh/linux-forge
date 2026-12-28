#!/usr/bin/env bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/erp.conf
# Production configuration: erp.conf (php-fpm-pool-config-erp-php- | as264)
# Track: app-servers-middleware | Environment: production
[erp]
user = www-data
group = www-data
listen = 127.0.0.1:19999
pm = dynamic
pm.max_children = 25
# End of managed configuration (as264)
EOF
