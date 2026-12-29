#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/catalog.properties
# Production configuration: catalog.properties (kafka-broker-config-catalog- | db212)
# Track: databases-messaging | Environment: production
# kafka topic catalog
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db212)
EOF
