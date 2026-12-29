#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/flags.properties
# Production configuration: flags.properties (kafka-broker-config-flags-ka | db230)
# Track: databases-messaging | Environment: production
# kafka topic flags
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db230)
EOF
