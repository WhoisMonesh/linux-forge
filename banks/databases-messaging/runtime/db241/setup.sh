#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/images.properties
# Production configuration: images.properties (kafka-broker-config-images-k | db241)
# Track: databases-messaging | Environment: production
# kafka topic images
LEGACY_DRIFT_DB241
compression.type=lz4
num.partitions=6
# End of managed configuration (db241)
EOF
