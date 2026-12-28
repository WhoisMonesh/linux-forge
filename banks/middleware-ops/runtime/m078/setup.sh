#!/usr/bin/env bash
mkdir -p /etc/security/limits.d
cat <<'EOF' > /etc/security/limits.d/redis.conf
# Production configuration: redis.conf (raise-open-file-limits-for-r | m078)
# Track: middleware-ops | Environment: production
LEGACY_DRIFT_M078
# End of managed configuration (m078)
EOF
