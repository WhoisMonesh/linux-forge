#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/legal.properties
# Production configuration: legal.properties (kafka-broker-config-legal-ka | db248)
# Track: databases-messaging | Environment: production
# kafka topic legal
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db248)
EOF
