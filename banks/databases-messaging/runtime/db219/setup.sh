#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/dashboard.properties
# Production configuration: dashboard.properties (kafka-broker-config-dashboar | db219)
# Track: databases-messaging | Environment: production
# kafka topic dashboard
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db219)
EOF
