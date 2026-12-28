#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cms.conf
# Production configuration: cms.conf (tmpfiles-d-cleanup-spec-cms- | rh209)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH209 0750 root root 1d
# End of managed configuration (rh209)
EOF
