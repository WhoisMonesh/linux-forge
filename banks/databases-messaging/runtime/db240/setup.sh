#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/identity.properties
# Production configuration: identity.properties (kafka-broker-config-identity | db240)
# Track: databases-messaging | Environment: production
# kafka topic identity
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db240)
EOF
