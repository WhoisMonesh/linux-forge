#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/invoice.properties
# Production configuration: invoice.properties (kafka-broker-config-invoice- | db244)
# Track: databases-messaging | Environment: production
# kafka topic invoice
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db244)
EOF
