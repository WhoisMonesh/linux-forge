#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/kiosk.properties
# Production configuration: kiosk.properties (kafka-broker-config-kiosk-ka | db246)
# Track: databases-messaging | Environment: production
# kafka topic kiosk
LEGACY_DRIFT_DB246
compression.type=lz4
num.partitions=6
# End of managed configuration (db246)
EOF
