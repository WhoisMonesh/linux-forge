#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/forms.properties
# Production configuration: forms.properties (kafka-broker-config-forms-ka | db231)
# Track: databases-messaging | Environment: production
# kafka topic forms
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db231)
EOF
