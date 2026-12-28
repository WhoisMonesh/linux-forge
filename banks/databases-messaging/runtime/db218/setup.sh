#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/crm.properties
# Production configuration: crm.properties (kafka-broker-config-crm-kafk | db218)
# Track: databases-messaging | Environment: production
# kafka topic crm
LEGACY_DRIFT_DB218
compression.type=lz4
num.partitions=6
# End of managed configuration (db218)
EOF
