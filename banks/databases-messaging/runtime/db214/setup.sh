#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/chat.properties
# Production configuration: chat.properties (kafka-broker-config-chat-kaf | db214)
# Track: databases-messaging | Environment: production
# kafka topic chat
LEGACY_DRIFT_DB214
compression.type=lz4
num.partitions=6
# End of managed configuration (db214)
EOF
