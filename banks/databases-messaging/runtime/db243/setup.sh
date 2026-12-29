#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/inventory.properties
# Production configuration: inventory.properties (kafka-broker-config-inventor | db243)
# Track: databases-messaging | Environment: production
# kafka topic inventory
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db243)
EOF
