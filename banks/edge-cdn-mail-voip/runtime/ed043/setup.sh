#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/git.cf
# Production configuration: git.cf (postfix-transport-map-git-po | ed043)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED043 smtp:[10.40.1.52]:25
# End of managed configuration (ed043)
EOF
