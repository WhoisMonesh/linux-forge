#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/form.cf
# Production configuration: form.cf (postfix-transport-map-form-p | ed040)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED040 smtp:[10.40.1.49]:25
# End of managed configuration (ed040)
EOF
