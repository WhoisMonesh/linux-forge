#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/analytics.properties
# Production configuration: analytics.properties (kafka-broker-config-analytic | db203)
# Track: databases-messaging | Environment: production
# kafka topic analytics
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db203)
EOF
