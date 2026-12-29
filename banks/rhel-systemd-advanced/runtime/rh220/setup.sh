#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/exp.conf
# Production configuration: exp.conf (tmpfiles-d-cleanup-spec-exp- | rh220)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh220)
EOF
