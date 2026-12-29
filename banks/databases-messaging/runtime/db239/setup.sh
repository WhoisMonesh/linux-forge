#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/hr.properties
# Production configuration: hr.properties (kafka-broker-config-hr-kafka | db239)
# Track: databases-messaging | Environment: production
# kafka topic hr
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db239)
EOF
