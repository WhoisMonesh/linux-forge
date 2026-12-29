#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/cart.properties
# Production configuration: cart.properties (kafka-broker-config-cart-kaf | db211)
# Track: databases-messaging | Environment: production
# kafka topic cart
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db211)
EOF
