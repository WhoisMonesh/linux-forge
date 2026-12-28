#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/admin.properties
# Production configuration: admin.properties (kafka-broker-config-admin-ka | db202)
# Track: databases-messaging | Environment: production
# kafka topic admin
LEGACY_DRIFT_DB202
compression.type=lz4
num.partitions=6
# End of managed configuration (db202)
EOF
