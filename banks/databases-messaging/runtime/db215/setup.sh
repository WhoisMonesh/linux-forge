#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/checkout.properties
# Production configuration: checkout.properties (kafka-broker-config-checkout | db215)
# Track: databases-messaging | Environment: production
# kafka topic checkout
LEGACY_DRIFT_DB215
compression.type=lz4
num.partitions=6
# End of managed configuration (db215)
EOF
