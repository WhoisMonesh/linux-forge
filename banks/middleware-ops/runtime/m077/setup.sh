#!/usr/bin/env bash
mkdir -p /etc/security/limits.d
cat <<'EOF' > /etc/security/limits.d/pg.conf
# Production configuration: pg.conf (raise-open-file-limits-for-p | m077)
# Track: middleware-ops | Environment: production
keepalive_disabled
# End of managed configuration (m077)
EOF
