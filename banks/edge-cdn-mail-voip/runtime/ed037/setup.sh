#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/fin.cf
# Production configuration: fin.cf (postfix-transport-map-fin-po | ed037)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED037 smtp:[10.40.1.46]:25
# End of managed configuration (ed037)
EOF
