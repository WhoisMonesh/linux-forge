#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/geo.properties
# Production configuration: geo.properties (kafka-broker-config-geo-kafk | db235)
# Track: databases-messaging | Environment: production
# kafka topic geo
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db235)
EOF
