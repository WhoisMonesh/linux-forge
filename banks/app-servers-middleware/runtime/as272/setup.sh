#!/usr/bin/env bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/forum.conf
# Production configuration: forum.conf (php-fpm-pool-config-forum-ph | as272)
# Track: app-servers-middleware | Environment: production
[forum]
user = www-data
group = www-data
listen = 127.0.0.1:19999
pm = dynamic
pm.max_children = 25
# End of managed configuration (as272)
EOF
