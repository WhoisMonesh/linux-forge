#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/accounts.properties
# Production configuration: accounts.properties (kafka-broker-config-accounts | db201)
# Track: databases-messaging | Environment: production
# kafka topic accounts
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db201)
EOF
