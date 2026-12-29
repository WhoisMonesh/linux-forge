#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/audit.properties
# Production configuration: audit.properties (kafka-broker-config-audit-ka | db206)
# Track: databases-messaging | Environment: production
# kafka topic audit
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db206)
EOF
