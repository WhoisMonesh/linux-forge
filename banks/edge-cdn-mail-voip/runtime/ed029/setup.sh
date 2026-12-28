#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/dns.cf
# Production configuration: dns.cf (postfix-transport-map-dns-po | ed029)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED029 smtp:[10.40.1.38]:25
# End of managed configuration (ed029)
EOF
