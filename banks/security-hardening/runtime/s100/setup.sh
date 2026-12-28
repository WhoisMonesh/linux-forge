#!/usr/bin/env bash
mkdir -p /etc
cat <<'EOF' > /etc/issue.net
# Production configuration (issue.net | security-hardening/s100)
LEGACY_DRIFT_S100
# End managed section (s100)
EOF
