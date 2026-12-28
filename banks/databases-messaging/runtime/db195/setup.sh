#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/jobs.conf
# Production configuration: jobs.conf (rabbitmq-config-jobs-rabbitm | db195)
# Track: databases-messaging | Environment: production
# rabbitmq jobs
LEGACY_DRIFT_DB195
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db195)
EOF
