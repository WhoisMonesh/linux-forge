#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/iam.cf
# Production configuration: iam.cf (postfix-transport-map-iam-po | ed050)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED050 smtp:[10.40.1.59]:25
# End of managed configuration (ed050)
EOF
