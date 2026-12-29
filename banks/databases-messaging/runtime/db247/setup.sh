#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/ledger.properties
# Production configuration: ledger.properties (kafka-broker-config-ledger-k | db247)
# Track: databases-messaging | Environment: production
# kafka topic ledger
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db247)
EOF
