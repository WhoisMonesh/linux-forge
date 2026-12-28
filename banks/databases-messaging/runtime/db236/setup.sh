#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/graphql.properties
# Production configuration: graphql.properties (kafka-broker-config-graphql- | db236)
# Track: databases-messaging | Environment: production
# kafka topic graphql
LEGACY_DRIFT_DB236
compression.type=lz4
num.partitions=6
# End of managed configuration (db236)
EOF
