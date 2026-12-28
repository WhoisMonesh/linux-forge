#!/usr/bin/env bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/fraud.conf
# Production configuration: fraud.conf (php-fpm-pool-config-fraud-ph | as273)
# Track: app-servers-middleware | Environment: production
[fraud]
user = www-data
group = www-data
listen = 127.0.0.1:19999
pm = dynamic
pm.max_children = 25
# End of managed configuration (as273)
EOF
