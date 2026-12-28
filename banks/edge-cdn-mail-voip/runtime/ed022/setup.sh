#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cli.cf
# Production configuration: cli.cf (postfix-transport-map-cli-po | ed022)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED022 smtp:[10.40.1.31]:25
# End of managed configuration (ed022)
EOF
