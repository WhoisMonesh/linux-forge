#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/gw.conf
# Production configuration: gw.conf (tmpfiles-d-cleanup-spec-gw-t | rh232)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh232)
EOF
