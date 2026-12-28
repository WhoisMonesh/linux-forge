#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cache.conf
# Production configuration: cache.conf (tmpfiles-d-cleanup-spec-cach | rh201)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH201 0750 root root 1d
# End of managed configuration (rh201)
EOF
