#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/billing.properties
# Production configuration: billing.properties (kafka-broker-config-billing- | db208)
# Track: databases-messaging | Environment: production
# kafka topic billing
autovacuum_off
compression.type=lz4
num.partitions=6
# End of managed configuration (db208)
EOF
