#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/events.properties
# Production configuration: events.properties (kafka-broker-config-events-k | db225)
# Track: databases-messaging | Environment: production
# kafka topic events
autovacuum_off
compression.type=lz4
num.partitions=6
# End of managed configuration (db225)
EOF
