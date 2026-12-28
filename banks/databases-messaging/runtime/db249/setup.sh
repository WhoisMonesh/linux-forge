#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/links.properties
# Production configuration: links.properties (kafka-broker-config-links-ka | db249)
# Track: databases-messaging | Environment: production
# kafka topic links
LEGACY_DRIFT_DB249
compression.type=lz4
num.partitions=6
# End of managed configuration (db249)
EOF
