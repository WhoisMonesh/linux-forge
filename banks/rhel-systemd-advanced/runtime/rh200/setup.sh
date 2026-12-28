#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/bus.conf
# Production configuration: bus.conf (tmpfiles-d-cleanup-spec-bus- | rh200)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH200 0750 root root 1d
# End of managed configuration (rh200)
EOF
