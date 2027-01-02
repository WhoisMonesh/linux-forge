#!/usr/bin/env bash
mkdir -p /etc/security/limits.d
cat <<'EOF' > /etc/security/limits.d/www.conf
# Production configuration: www.conf (raise-open-file-limits-for-w | m076)
# Track: middleware-ops | Environment: production
keepalive_disabled
# End of managed configuration (m076)
EOF
