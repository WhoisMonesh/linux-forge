#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/gateway.properties
# Production configuration: gateway.properties (kafka-broker-config-gateway- | db234)
# Track: databases-messaging | Environment: production
# kafka topic gateway
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db234)
EOF
