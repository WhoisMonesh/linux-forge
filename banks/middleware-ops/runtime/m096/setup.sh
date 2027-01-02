#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/ldap-sync
# Production configuration (ldap-sync | middleware-ops/m096)
keepalive_disabled
# End managed section (m096)
EOF
