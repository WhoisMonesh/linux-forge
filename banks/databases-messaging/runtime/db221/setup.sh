#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/docs.properties
# Production configuration: docs.properties (kafka-broker-config-docs-kaf | db221)
# Track: databases-messaging | Environment: production
# kafka topic docs
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db221)
EOF
