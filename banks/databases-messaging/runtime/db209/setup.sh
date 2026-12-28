#!/usr/bin/env bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/blog.properties
# Production configuration: blog.properties (kafka-broker-config-blog-kaf | db209)
# Track: databases-messaging | Environment: production
# kafka topic blog
LEGACY_DRIFT_DB209
compression.type=lz4
num.partitions=6
# End of managed configuration (db209)
EOF
