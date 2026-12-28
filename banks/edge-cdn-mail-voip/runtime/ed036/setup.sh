#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/file.cf
# Production configuration: file.cf (postfix-transport-map-file-p | ed036)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED036 smtp:[10.40.1.45]:25
# End of managed configuration (ed036)
EOF
