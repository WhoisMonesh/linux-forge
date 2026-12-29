#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/forum.properties
# Production configuration: forum.properties (kafka-broker-config-forum-ka | db232)
# Track: databases-messaging | Environment: production
# kafka topic forum
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db232)
EOF
