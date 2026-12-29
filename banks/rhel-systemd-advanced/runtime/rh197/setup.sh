#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/bill.conf
# Production configuration: bill.conf (tmpfiles-d-cleanup-spec-bill | rh197)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh197)
EOF
