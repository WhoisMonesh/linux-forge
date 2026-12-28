#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/erp.properties
# Production configuration: erp.properties (kafka-broker-config-erp-kafk | db224)
# Track: databases-messaging | Environment: production
# kafka topic erp
LEGACY_DRIFT_DB224
compression.type=lz4
num.partitions=6
# End of managed configuration (db224)
EOF
