#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/loyalty.properties
# Production configuration: loyalty.properties (kafka-broker-config-loyalty- | db250)
# Track: databases-messaging | Environment: production
# kafka topic loyalty
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db250)
EOF
