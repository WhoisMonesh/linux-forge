#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/booking.properties
# Production configuration: booking.properties (kafka-broker-config-booking- | db210)
# Track: databases-messaging | Environment: production
# kafka topic booking
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db210)
EOF
