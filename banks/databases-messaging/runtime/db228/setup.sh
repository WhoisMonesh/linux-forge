#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/files.properties
# Production configuration: files.properties (kafka-broker-config-files-ka | db228)
# Track: databases-messaging | Environment: production
# kafka topic files
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db228)
EOF
