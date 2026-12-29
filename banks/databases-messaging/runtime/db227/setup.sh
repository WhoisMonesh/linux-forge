#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/feed.properties
# Production configuration: feed.properties (kafka-broker-config-feed-kaf | db227)
# Track: databases-messaging | Environment: production
# kafka topic feed
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db227)
EOF
