#!/usr/bin/env bash
mkdir -p /etc/security/limits.d
cat <<'EOF' > /etc/security/limits.d/pg.conf
# Production configuration: pg.conf (raise-open-file-limits-for-p | m077)
# Track: middleware-ops | Environment: production
deprecated_mw_val
# End of managed configuration (m077)
EOF
