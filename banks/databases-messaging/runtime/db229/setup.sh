#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/finance.properties
# Production configuration: finance.properties (kafka-broker-config-finance- | db229)
# Track: databases-messaging | Environment: production
# kafka topic finance
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db229)
EOF
