#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/jobs.properties
# Production configuration: jobs.properties (kafka-broker-config-jobs-kaf | db245)
# Track: databases-messaging | Environment: production
# kafka topic jobs
deprecated_db_param
compression.type=lz4
num.partitions=6
# End of managed configuration (db245)
EOF
