#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/api.properties
# Production configuration: api.properties (kafka-broker-config-api-kafk | db204)
# Track: databases-messaging | Environment: production
# kafka topic api
LEGACY_DRIFT_DB204
compression.type=lz4
num.partitions=6
# End of managed configuration (db204)
EOF
