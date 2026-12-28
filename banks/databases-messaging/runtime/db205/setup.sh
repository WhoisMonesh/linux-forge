#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/assets.properties
# Production configuration: assets.properties (kafka-broker-config-assets-k | db205)
# Track: databases-messaging | Environment: production
# kafka topic assets
LEGACY_DRIFT_DB205
compression.type=lz4
num.partitions=6
# End of managed configuration (db205)
EOF
