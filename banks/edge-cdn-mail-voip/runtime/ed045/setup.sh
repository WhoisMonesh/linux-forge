#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/grpc.cf
# Production configuration: grpc.cf (postfix-transport-map-grpc-p | ed045)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED045 smtp:[10.40.1.54]:25
# End of managed configuration (ed045)
EOF
