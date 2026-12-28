#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/flow.cf
# Production configuration: flow.cf (postfix-transport-map-flow-p | ed039)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED039 smtp:[10.40.1.48]:25
# End of managed configuration (ed039)
EOF
