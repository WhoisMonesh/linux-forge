#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/graphql.properties
# Production configuration: graphql.properties (kafka-broker-config-graphql- | db236)
# Track: databases-messaging | Environment: production
# kafka topic graphql
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db236)
EOF
