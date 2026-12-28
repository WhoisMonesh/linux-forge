#!/usr/bin/env bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/cms.conf
# Production configuration: cms.conf (php-fpm-pool-config-cms-php- | as256)
# Track: app-servers-middleware | Environment: production
[cms]
user = www-data
group = www-data
listen = 127.0.0.1:19999
pm = dynamic
pm.max_children = 25
# End of managed configuration (as256)
EOF
