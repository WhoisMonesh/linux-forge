#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/config.properties
# Production configuration: config.properties (kafka-broker-config-config-k | db217)
# Track: databases-messaging | Environment: production
# kafka topic config
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db217)
EOF
