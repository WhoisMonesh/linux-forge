#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/cdn.properties
# Production configuration: cdn.properties (kafka-broker-config-cdn-kafk | db213)
# Track: databases-messaging | Environment: production
# kafka topic cdn
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db213)
EOF
