#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/exp.cf
# Production configuration: exp.cf (postfix-transport-map-exp-po | ed034)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED034 smtp:[10.40.1.43]:25
# End of managed configuration (ed034)
EOF
