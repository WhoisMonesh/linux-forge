#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/downloads.properties
# Production configuration: downloads.properties (kafka-broker-config-download | db222)
# Track: databases-messaging | Environment: production
# kafka topic downloads
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db222)
EOF
