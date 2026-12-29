#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/data.properties
# Production configuration: data.properties (kafka-broker-config-data-kaf | db220)
# Track: databases-messaging | Environment: production
# kafka topic data
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db220)
EOF
