#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/ha.conf
# Production configuration: ha.conf (tmpfiles-d-cleanup-spec-ha-t | rh233)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh233)
EOF
