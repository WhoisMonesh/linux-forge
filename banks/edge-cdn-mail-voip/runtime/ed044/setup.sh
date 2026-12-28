#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/gql.cf
# Production configuration: gql.cf (postfix-transport-map-gql-po | ed044)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED044 smtp:[10.40.1.53]:25
# End of managed configuration (ed044)
EOF
