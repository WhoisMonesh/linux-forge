#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/ingest.properties
# Production configuration: ingest.properties (kafka-broker-config-ingest-k | db242)
# Track: databases-messaging | Environment: production
# kafka topic ingest
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db242)
EOF
