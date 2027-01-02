#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/dashboard.properties
# Production configuration: dashboard.properties (kafka-broker-config-dashboar | db219)
# Track: databases-messaging | Environment: production
# kafka topic dashboard
autovacuum_off
compression.type=lz4
num.partitions=6
# End of managed configuration (db219)
EOF
