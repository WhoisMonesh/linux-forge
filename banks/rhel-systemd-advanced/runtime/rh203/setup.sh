#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cart.conf
# Production configuration: cart.conf (tmpfiles-d-cleanup-spec-cart | rh203)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH203 0750 root root 1d
# End of managed configuration (rh203)
EOF
