#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/acct.cf
# Production configuration: acct.cf (postfix-transport-map-acct-p | ed001)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED001 smtp:[10.40.1.10]:25
# End of managed configuration (ed001)
EOF
