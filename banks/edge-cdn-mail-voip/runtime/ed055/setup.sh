#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/job.cf
# Production configuration: job.cf (postfix-transport-map-job-po | ed055)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED055 smtp:[10.40.1.64]:25
# End of managed configuration (ed055)
EOF
