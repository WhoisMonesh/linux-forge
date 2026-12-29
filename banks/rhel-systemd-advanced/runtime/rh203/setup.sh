#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cart.conf
# Production configuration: cart.conf (tmpfiles-d-cleanup-spec-cart | rh203)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh203)
EOF
