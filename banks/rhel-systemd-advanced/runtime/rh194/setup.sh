#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/auto.conf
# Production configuration: auto.conf (tmpfiles-d-cleanup-spec-auto | rh194)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh194)
EOF
