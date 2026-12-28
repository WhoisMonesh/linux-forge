#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cert.conf
# Production configuration: cert.conf (tmpfiles-d-cleanup-spec-cert | rh205)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH205 0750 root root 1d
# End of managed configuration (rh205)
EOF
