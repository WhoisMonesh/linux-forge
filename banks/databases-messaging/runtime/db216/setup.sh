#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/cms.properties
# Production configuration: cms.properties (kafka-broker-config-cms-kafk | db216)
# Track: databases-messaging | Environment: production
# kafka topic cms
LEGACY_DRIFT_DB216
compression.type=lz4
num.partitions=6
# End of managed configuration (db216)
EOF
