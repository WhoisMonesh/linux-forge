#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/ci.conf
# Production configuration: ci.conf (tmpfiles-d-cleanup-spec-ci-t | rh207)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH207 0750 root root 1d
# End of managed configuration (rh207)
EOF
