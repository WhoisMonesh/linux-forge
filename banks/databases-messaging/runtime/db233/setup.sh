#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/fraud.properties
# Production configuration: fraud.properties (kafka-broker-config-fraud-ka | db233)
# Track: databases-messaging | Environment: production
# kafka topic fraud
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db233)
EOF
