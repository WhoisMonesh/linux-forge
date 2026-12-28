#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/docs.cf
# Production configuration: docs.cf (postfix-transport-map-docs-p | ed030)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED030 smtp:[10.40.1.39]:25
# End of managed configuration (ed030)
EOF
