#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/helpdesk.properties
# Production configuration: helpdesk.properties (kafka-broker-config-helpdesk | db238)
# Track: databases-messaging | Environment: production
# kafka topic helpdesk
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db238)
EOF
